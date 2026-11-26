import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/auth/session_expiry.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_providers.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';
import 'package:heavens_architecture/shared/search/global_search_controller.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/auth_fakes.dart';

class _MockRepository extends Mock implements AuthRepository {}

void main() {
  late _MockRepository repository;
  late SessionExpiry expiry;

  setUp(() {
    repository = _MockRepository();
    expiry = SessionExpiry();
  });

  tearDown(() => expiry.dispose());

  ProviderContainer container() => ProviderContainer.test(
    overrides: [
      authRepositoryProvider.overrideWithValue(repository),
      sessionExpiryProvider.overrideWithValue(expiry),
    ],
  );

  /// Reads the session and lets the startup restore finish.
  Future<SessionState> settle(ProviderContainer c) async {
    c.read(sessionControllerProvider);
    await pumpEventQueue();
    return c.read(sessionControllerProvider);
  }

  test('starts restoring', () {
    when(
      () => repository.hasSavedSession(),
    ).thenAnswer((_) async => right(false));

    expect(
      container().read(sessionControllerProvider),
      isA<SessionRestoring>(),
    );
  });

  test('restoring → signed out when nothing is saved', () async {
    when(
      () => repository.hasSavedSession(),
    ).thenAnswer((_) async => right(false));

    final state = await settle(container());

    expect(state, const SessionState.signedOut());
    verifyNever(() => repository.getAccount());
  });

  test('restoring → active and publishes the role', () async {
    when(
      () => repository.hasSavedSession(),
    ).thenAnswer((_) async => right(true));
    when(
      () => repository.getAccount(),
    ).thenAnswer((_) async => right(testAccount(role: UserRole.viewer)));
    final c = container();

    final state = await settle(c);

    expect(state, isA<SessionActive>());
    expect(c.read(currentUserRoleProvider), UserRole.viewer);
  });

  test('restoring → restore failed when offline, keeping tokens', () async {
    when(
      () => repository.hasSavedSession(),
    ).thenAnswer((_) async => right(true));
    when(
      () => repository.getAccount(),
    ).thenAnswer((_) async => left(const Failure.network()));

    final state = await settle(container());

    expect(state, const SessionState.restoreFailed(failure: Failure.network()));
  });

  test('401 with tokens gone → signed out, session expired', () async {
    var saved = true;
    when(
      () => repository.hasSavedSession(),
    ).thenAnswer((_) async => right(saved));
    when(() => repository.getAccount()).thenAnswer((_) async {
      saved = false; // the rejected refresh cleared them
      return left(const Failure.unauthorized());
    });

    final state = await settle(container());

    expect(
      state,
      const SessionState.signedOut(reason: SignOutReason.sessionExpired),
    );
  });

  test('a session expiry signal signs out with the reason', () async {
    when(
      () => repository.hasSavedSession(),
    ).thenAnswer((_) async => right(true));
    when(
      () => repository.getAccount(),
    ).thenAnswer((_) async => right(testAccount()));
    final c = container();
    await settle(c);

    expiry.signal(SessionEndReason.sessionRevoked);
    await pumpEventQueue();

    expect(
      c.read(sessionControllerProvider),
      const SessionState.signedOut(reason: SignOutReason.sessionRevoked),
    );
    expect(c.read(currentUserRoleProvider), isNull);
  });

  test('sign out clears search and ends the session', () async {
    when(
      () => repository.hasSavedSession(),
    ).thenAnswer((_) async => right(true));
    when(
      () => repository.getAccount(),
    ).thenAnswer((_) async => right(testAccount()));
    when(() => repository.signOut()).thenAnswer((_) async => right(unit));
    final c = container();
    await settle(c);
    c.read(globalSearchControllerProvider.notifier).update('cement');

    await c.read(sessionControllerProvider.notifier).signOut();

    expect(
      c.read(sessionControllerProvider),
      const SessionState.signedOut(reason: SignOutReason.signedOut),
    );
    expect(c.read(globalSearchControllerProvider), '');
    verify(() => repository.signOut()).called(1);
  });

  test('reload after a switch passes through restoring', () async {
    when(
      () => repository.hasSavedSession(),
    ).thenAnswer((_) async => right(true));
    when(
      () => repository.getAccount(),
    ).thenAnswer((_) async => right(testAccount()));
    final c = container();
    await settle(c);
    final seen = <SessionState>[];
    c.listen(sessionControllerProvider, (_, next) => seen.add(next));

    await c.read(sessionControllerProvider.notifier).reloadAfterSwitch();

    expect(seen.first, isA<SessionRestoring>());
    expect(seen.last, isA<SessionActive>());
  });

  test('ends after a password change with that reason', () async {
    when(
      () => repository.hasSavedSession(),
    ).thenAnswer((_) async => right(false));
    final c = container();
    await settle(c);

    c.read(sessionControllerProvider.notifier).endAfterPasswordChange();

    expect(
      c.read(sessionControllerProvider),
      const SessionState.signedOut(reason: SignOutReason.passwordChanged),
    );
  });
}
