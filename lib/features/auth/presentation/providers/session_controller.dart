import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/auth/session_expiry.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_providers.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';
import 'package:heavens_architecture/shared/search/global_search_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_controller.g.dart';

/// The app-wide session: restored on startup, ended by sign-out or by the
/// network layer (`SessionExpiry`). It publishes the member's role to
/// `currentUserRoleProvider`, which drives the shell's role visibility.
@Riverpod(keepAlive: true)
class SessionController extends _$SessionController {
  @override
  SessionState build() {
    final subscription = ref
        .watch(sessionExpiryProvider)
        .events
        .listen(_onExpired);
    ref.onDispose(subscription.cancel);
    listenSelf((_, next) => _publishRole(next));
    unawaited(Future.microtask(restore));
    return const SessionState.restoring();
  }

  /// Restores a saved session, or reports signed out when there is none.
  Future<void> restore() async {
    state = const SessionState.restoring();
    final saved = await ref.read(hasSavedSessionProvider)(const NoParams());
    if (!ref.mounted) return;
    if (!saved.getOrElse((_) => false)) {
      state = const SessionState.signedOut();
      return;
    }
    await _loadAccount();
  }

  /// Loads the account after a confirmed sign-in or registration.
  Future<void> establish() => _loadAccount();

  /// Reloads the account for the business just switched to. Passing through
  /// [SessionRestoring] unmounts the shell, so no screen keeps data from the
  /// previous business.
  Future<void> reloadAfterSwitch() async {
    state = const SessionState.restoring();
    _clearSharedUiState();
    await _loadAccount();
  }

  /// Signs out on this device. Local tokens are cleared even offline.
  Future<void> signOut() async {
    final current = state;
    if (current is SessionActive) {
      if (current.isSigningOut) return;
      state = current.copyWith(isSigningOut: true);
    }
    await ref.read(signOutProvider)(const NoParams());
    if (!ref.mounted) return;
    _clearSharedUiState();
    state = const SessionState.signedOut(reason: SignOutReason.signedOut);
  }

  /// Ends the session after a password change; the server already revoked
  /// every refresh token and the repository cleared the local ones.
  void endAfterPasswordChange() {
    _clearSharedUiState();
    state = const SessionState.signedOut(
      reason: SignOutReason.passwordChanged,
    );
  }

  Future<void> _loadAccount() async {
    final result = await ref.read(getAccountProvider)(const NoParams());
    if (!ref.mounted) return;
    switch (result) {
      case Right(value: final account):
        state = SessionState.active(account: account);
      case Left(value: final UnauthorizedFailure failure):
        // A rejected refresh already cleared the tokens; if they are still
        // here the refresh never reached a verdict, so offer a retry.
        final saved = await ref.read(hasSavedSessionProvider)(const NoParams());
        if (!ref.mounted) return;
        state = saved.getOrElse((_) => false)
            ? SessionState.restoreFailed(failure: failure)
            : const SessionState.signedOut(
                reason: SignOutReason.sessionExpired,
              );
      case Left(value: final failure):
        state = SessionState.restoreFailed(failure: failure);
    }
  }

  void _onExpired(SessionEndReason reason) {
    if (state is SessionSignedOut) return;
    _clearSharedUiState();
    state = SessionState.signedOut(
      reason: switch (reason) {
        SessionEndReason.sessionExpired => SignOutReason.sessionExpired,
        SessionEndReason.sessionRevoked => SignOutReason.sessionRevoked,
      },
    );
  }

  void _publishRole(SessionState next) {
    final role = next is SessionActive ? next.account.role : null;
    ref.read(currentUserRoleProvider.notifier).update(role);
  }

  // Search text belongs to the previous person or business.
  void _clearSharedUiState() =>
      ref.read(globalSearchControllerProvider.notifier).clear();
}
