import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_change.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_reset.dart';
import 'package:heavens_architecture/features/auth/domain/entities/registration.dart';
import 'package:heavens_architecture/features/auth/domain/entities/sign_in_credentials.dart';
import 'package:heavens_architecture/features/auth/domain/entities/signed_in_user.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:heavens_architecture/features/auth/presentation/models/change_password_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/models/register_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/models/reset_password_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/models/sign_in_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_form_state.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_providers.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/change_password_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/forgot_password_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/register_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/reset_password_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/sign_in_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/switch_business_controller.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/auth_fakes.dart';

class _MockRepository extends Mock implements AuthRepository {}

const _user = SignedInUser(
  id: 'u-1',
  fullName: 'Asha Rao',
  email: 'asha@example.com',
  role: UserRole.owner,
  businessId: 'b-1',
  businessName: 'Heaven Architecture',
);

void main() {
  late _MockRepository repository;
  late ProviderContainer c;

  setUpAll(() {
    registerFallbackValue(const SignInCredentials(email: '', password: ''));
    registerFallbackValue(
      const Registration(
        businessName: '',
        fullName: '',
        email: '',
        password: '',
      ),
    );
    registerFallbackValue(
      const PasswordChange(currentPassword: '', newPassword: ''),
    );
    registerFallbackValue(
      const PasswordReset(email: '', token: '', newPassword: ''),
    );
  });

  setUp(() {
    repository = _MockRepository();
    when(
      () => repository.getAccount(),
    ).thenAnswer((_) async => right(testAccount()));
    c = ProviderContainer.test(
      overrides: [
        authRepositoryProvider.overrideWithValue(repository),
        // The session is driven by the controller under test only.
        sessionControllerProvider.overrideWith(
          () => FakeSessionController(const SessionState.signedOut()),
        ),
      ],
    );
  });

  group('SignInController', () {
    const form = SignInFormData(email: 'a@b.c', password: 'pw');

    test('idle → submitting → done, and loads the account', () async {
      when(
        () => repository.signIn(any()),
      ).thenAnswer((_) async => right(_user));
      final sub = c.listen(signInControllerProvider, (_, _) {});
      final future = c.read(signInControllerProvider.notifier).submit(form);

      expect(sub.read().isSubmitting, isTrue);
      await future;

      expect(sub.read().isDone, isTrue);
      expect(c.read(sessionControllerProvider), isA<SessionActive>());
    });

    test('idle → submitting → failure, keeping the form open', () async {
      const failure = Failure.unauthorized(
        message: 'Invalid email or password.',
      );
      when(
        () => repository.signIn(any()),
      ).thenAnswer((_) async => left(failure));
      final sub = c.listen(signInControllerProvider, (_, _) {});

      await c.read(signInControllerProvider.notifier).submit(form);

      expect(sub.read(), const AuthFormState(failure: failure));
      expect(c.read(sessionControllerProvider), isA<SessionSignedOut>());
    });
  });

  group('RegisterController', () {
    const form = RegisterFormData(
      businessName: 'New Co',
      fullName: 'Asha Rao',
      email: 'asha@example.com',
      password: 'Passw0rd!123',
    );

    test('signs the new owner in', () async {
      when(
        () => repository.register(any()),
      ).thenAnswer((_) async => right(_user));
      final sub = c.listen(registerControllerProvider, (_, _) {});

      await c.read(registerControllerProvider.notifier).submit(form);

      expect(sub.read().isDone, isTrue);
      expect(c.read(sessionControllerProvider), isA<SessionActive>());
    });

    test('keeps a conflict on the form', () async {
      const failure = Failure.conflict(message: 'Email already registered.');
      when(
        () => repository.register(any()),
      ).thenAnswer((_) async => left(failure));
      final sub = c.listen(registerControllerProvider, (_, _) {});

      await c.read(registerControllerProvider.notifier).submit(form);

      expect(sub.read().failure, failure);
    });
  });

  group('ForgotPasswordController', () {
    test('remembers the email once sent', () async {
      when(
        () => repository.requestPasswordReset(any()),
      ).thenAnswer((_) async => right(unit));
      final sub = c.listen(forgotPasswordControllerProvider, (_, _) {});

      await c.read(forgotPasswordControllerProvider.notifier).submit('a@b.c');

      expect(sub.read(), const AuthFormState(isDone: true, email: 'a@b.c'));
    });

    test('shows a rate limit failure', () async {
      const failure = Failure.rateLimited(message: 'Too many requests.');
      when(
        () => repository.requestPasswordReset(any()),
      ).thenAnswer((_) async => left(failure));
      final sub = c.listen(forgotPasswordControllerProvider, (_, _) {});

      await c.read(forgotPasswordControllerProvider.notifier).submit('a@b.c');

      expect(sub.read().failure, failure);
    });
  });

  group('ResetPasswordController', () {
    const form = ResetPasswordFormData(
      email: 'a@b.c',
      token: '123456',
      newPassword: 'Passw0rd!123',
    );

    test('completes', () async {
      when(
        () => repository.resetPassword(any()),
      ).thenAnswer((_) async => right(unit));
      final sub = c.listen(resetPasswordControllerProvider, (_, _) {});

      await c.read(resetPasswordControllerProvider.notifier).submit(form);

      expect(sub.read().isDone, isTrue);
    });

    test('shows a bad code on the token field', () async {
      const failure = Failure.validation(
        message: 'Validation failed.',
        fields: {
          'token': ['The reset code is invalid or has expired.'],
        },
      );
      when(
        () => repository.resetPassword(any()),
      ).thenAnswer((_) async => left(failure));
      final sub = c.listen(resetPasswordControllerProvider, (_, _) {});

      await c.read(resetPasswordControllerProvider.notifier).submit(form);

      expect(sub.read().failure, failure);
    });
  });

  group('ChangePasswordController', () {
    const form = ChangePasswordFormData(
      currentPassword: 'old',
      newPassword: 'Passw0rd!123',
    );

    test('completes', () async {
      when(
        () => repository.changePassword(any()),
      ).thenAnswer((_) async => right(unit));
      final sub = c.listen(changePasswordControllerProvider, (_, _) {});

      await c.read(changePasswordControllerProvider.notifier).submit(form);

      expect(sub.read().isDone, isTrue);
    });

    // The repository has already cleared the tokens, so an active session
    // here would leave the shell up (for example after Back) while every
    // request fails with a 401 that nothing turns into a sign-out.
    test('ends the active session as soon as the change succeeds', () async {
      when(
        () => repository.changePassword(any()),
      ).thenAnswer((_) async => right(unit));
      final active = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(repository),
          sessionControllerProvider.overrideWith(
            () => FakeSessionController(
              SessionState.active(account: testAccount()),
            ),
          ),
        ],
      );
      final sub = active.listen(changePasswordControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await active.read(changePasswordControllerProvider.notifier).submit(form);

      expect(
        active.read(sessionControllerProvider),
        const SessionState.signedOut(reason: SignOutReason.passwordChanged),
      );
    });

    test('keeps the session when the change fails', () async {
      when(() => repository.changePassword(any())).thenAnswer(
        (_) async =>
            left(const Failure.unauthorized(message: 'Wrong password.')),
      );
      final active = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(repository),
          sessionControllerProvider.overrideWith(
            () => FakeSessionController(
              SessionState.active(account: testAccount()),
            ),
          ),
        ],
      );
      final sub = active.listen(changePasswordControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await active.read(changePasswordControllerProvider.notifier).submit(form);

      expect(active.read(sessionControllerProvider), isA<SessionActive>());
    });

    test('fails', () async {
      const failure = Failure.network();
      when(
        () => repository.changePassword(any()),
      ).thenAnswer((_) async => left(failure));
      final sub = c.listen(changePasswordControllerProvider, (_, _) {});

      await c.read(changePasswordControllerProvider.notifier).submit(form);

      expect(sub.read().failure, failure);
    });
  });

  group('SwitchBusinessController', () {
    test('switches, then reloads the session', () async {
      when(
        () => repository.switchBusiness('b-2'),
      ).thenAnswer((_) async => right(_user));
      final sub = c.listen(switchBusinessControllerProvider, (_, _) {});
      final future = c
          .read(switchBusinessControllerProvider.notifier)
          .select('b-2');

      expect(sub.read().switchingId, 'b-2');
      await future;

      verify(() => repository.getAccount()).called(1);
      expect(c.read(sessionControllerProvider), isA<SessionActive>());
    });

    test('keeps the list and shows a forbidden switch', () async {
      const failure = Failure.forbidden(message: 'Not a member.');
      when(
        () => repository.switchBusiness('b-2'),
      ).thenAnswer((_) async => left(failure));
      final sub = c.listen(switchBusinessControllerProvider, (_, _) {});

      await c.read(switchBusinessControllerProvider.notifier).select('b-2');

      expect(sub.read().failure, failure);
      expect(sub.read().switchingId, isNull);
      verifyNever(() => repository.getAccount());
    });
  });
}
