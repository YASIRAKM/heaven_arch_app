import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/config/app_config.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/auth/domain/entities/membership.dart';
import 'package:heavens_architecture/features/auth/domain/entities/sign_in_credentials.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/account_menu_button.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/session_page.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/sign_in_page.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/switch_business_page.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_providers.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/auth_fakes.dart';
import '../../../../helpers/pump_app.dart';

class _MockRepository extends Mock implements AuthRepository {}

void main() {
  late _MockRepository repository;

  setUpAll(
    () => registerFallbackValue(
      const SignInCredentials(email: '', password: ''),
    ),
  );

  setUp(() => repository = _MockRepository());

  Future<void> pump(WidgetTester tester, Widget page, SessionState session) =>
      tester.pumpApp(
        page,
        overrides: [
          authRepositoryProvider.overrideWithValue(repository),
          sessionControllerProvider.overrideWith(
            () => FakeSessionController(session),
          ),
        ],
      );

  testWidgets('SignInPage shows why the session ended', (tester) async {
    await pump(
      tester,
      const SignInPage(),
      const SessionState.signedOut(reason: SignOutReason.sessionRevoked),
    );

    expect(find.textContaining('used elsewhere'), findsOneWidget);
  });

  testWidgets('SignInPage prefills sample credentials in debug dev mode', (
    tester,
  ) async {
    await pump(tester, const SignInPage(), const SessionState.signedOut());

    final fields = tester
        .widgetList<TextFormField>(find.byType(TextFormField))
        .toList();
    expect(fields[0].controller?.text, 'owner@heavenarchitecture.local');
    expect(fields[1].controller?.text, 'Owner@12345');
  });

  testWidgets('SignInPage leaves fields empty outside dev flavor', (
    tester,
  ) async {
    await tester.pumpApp(
      const SignInPage(),
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig.resolve(
            flavor: 'staging',
            apiBaseUrl: 'https://staging.example.com/api/v1',
          ),
        ),
        authRepositoryProvider.overrideWithValue(repository),
        sessionControllerProvider.overrideWith(
          () => FakeSessionController(const SessionState.signedOut()),
        ),
      ],
    );

    final fields = tester
        .widgetList<TextFormField>(find.byType(TextFormField))
        .toList();
    expect(fields[0].controller?.text, isEmpty);
    expect(fields[1].controller?.text, isEmpty);
  });

  testWidgets('SignInPage shows the server message on a failed sign-in', (
    tester,
  ) async {
    when(() => repository.signIn(any())).thenAnswer(
      (_) async => left(
        const Failure.unauthorized(message: 'Invalid email or password.'),
      ),
    );
    await pump(tester, const SignInPage(), const SessionState.signedOut());

    await tester.enterText(find.byType(TextFormField).at(0), 'a@b.c');
    await tester.enterText(find.byType(TextFormField).at(1), 'Wrong@12345');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Invalid email or password.'), findsOneWidget);
  });

  testWidgets('SessionPage offers a retry when restore failed', (tester) async {
    when(
      () => repository.hasSavedSession(),
    ).thenAnswer((_) async => right(false));
    await pump(
      tester,
      const SessionPage(),
      const SessionState.restoreFailed(failure: Failure.network()),
    );

    expect(find.text('Could not reach WorkLedger'), findsOneWidget);
  });

  testWidgets('SessionPage does not blame the connection for a 403', (
    tester,
  ) async {
    await pump(
      tester,
      const SessionPage(),
      const SessionState.restoreFailed(
        failure: Failure.forbidden(
          message: 'This account has no active business membership.',
        ),
      ),
    );

    expect(find.text('Could not load your account'), findsOneWidget);
    expect(find.text('Could not reach WorkLedger'), findsNothing);
    expect(
      find.text('This account has no active business membership.'),
      findsOneWidget,
    );
  });

  testWidgets('SessionPage signs out from a failed restore', (tester) async {
    when(() => repository.signOut()).thenAnswer((_) async => right(unit));
    await pump(
      tester,
      const SessionPage(),
      const SessionState.restoreFailed(
        failure: Failure.server(message: 'Something went wrong.'),
      ),
    );

    await tester.tap(find.widgetWithText(TextButton, 'Sign out'));
    // Signed out, the page falls back to its spinner (no router guard here),
    // so it never settles.
    await tester.pump();

    verify(() => repository.signOut()).called(1);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(SessionPage)),
    );
    expect(
      container.read(sessionControllerProvider),
      const SessionState.signedOut(reason: SignOutReason.signedOut),
    );
  });

  testWidgets('SwitchBusinessPage lists the memberships', (tester) async {
    await pump(
      tester,
      const SwitchBusinessPage(),
      SessionState.active(
        account: testAccount(
          memberships: const [
            Membership(
              businessId: 'b-1',
              businessName: 'Heaven Architecture',
              role: UserRole.owner,
              isDefault: true,
            ),
            Membership(
              businessId: 'b-2',
              businessName: 'Second Site Works',
              role: UserRole.administrator,
              isDefault: false,
            ),
          ],
        ),
      ),
    );

    expect(find.text('Second Site Works'), findsOneWidget);
    expect(find.text('Current'), findsOneWidget);
  });

  testWidgets('AccountMenuButton shows initials and signs out', (
    tester,
  ) async {
    when(() => repository.signOut()).thenAnswer((_) async => right(unit));
    await pump(
      tester,
      const Scaffold(body: Center(child: AccountMenuButton())),
      SessionState.active(account: testAccount()),
    );

    expect(find.text('AR'), findsOneWidget);
    await tester.tap(find.byTooltip('Account'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();

    verify(() => repository.signOut()).called(1);
  });
}
