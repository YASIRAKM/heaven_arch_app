import 'dart:async';

import 'package:heavens_architecture/core/auth/session_expiry.dart';
import 'package:heavens_architecture/core/auth/token_refresher.dart';
import 'package:heavens_architecture/core/auth/token_store.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/logging/app_logger.dart';

/// Result of one refresh attempt.
sealed class RefreshOutcome {
  const RefreshOutcome();
}

/// A new pair was issued and saved; retry with [accessToken].
final class RefreshSucceeded extends RefreshOutcome {
  const RefreshSucceeded(this.accessToken);

  final String accessToken;
}

/// The server rejected the refresh token, or there is none. Tokens are
/// cleared; the original 401 stands.
final class RefreshRejected extends RefreshOutcome {
  const RefreshRejected(this.reason);

  final SessionEndReason reason;
}

/// The refresh did not reach a verdict (offline, 429, 5xx). Tokens are kept,
/// so being offline never signs anyone out; the original error stands.
final class RefreshUnavailable extends RefreshOutcome {
  const RefreshUnavailable(this.error);

  final Object error;
}

/// Single-flight refresh. Refresh tokens rotate and reuse revokes the whole
/// family, so two parallel refreshes would sign the user out: every caller
/// during a refresh shares the one in flight.
///
/// A burst never re-sends refresh after a network failure; the next attempt
/// happens only when a later request gets its own 401.
final class TokenRefreshCoordinator {
  TokenRefreshCoordinator({
    required TokenStore store,
    required TokenRefresher refresher,
    required SessionExpiry expiry,
    required AppLogger logger,
  }) : _store = store,
       _refresher = refresher,
       _expiry = expiry,
       _logger = logger;

  final TokenStore _store;
  final TokenRefresher _refresher;
  final SessionExpiry _expiry;
  final AppLogger _logger;

  Future<RefreshOutcome>? _inFlight;

  /// Server message for a reused, already rotated token
  /// (`AuthService.RefreshAsync`). Sign-out is decided by the 401 status; the
  /// text only picks the reason shown to the user.
  static const _revokedMessage = 'Refresh token has been revoked.';

  /// Starts a refresh, or joins the one in flight.
  Future<RefreshOutcome> refresh() =>
      _inFlight ??= _run().whenComplete(() => _inFlight = null);

  Future<RefreshOutcome> _run() async {
    final String refreshToken;
    try {
      final tokens = await _store.read();
      if (tokens == null) {
        // Nothing to end: no expiry signal, so an anonymous 401 cannot loop.
        return const RefreshRejected(SessionEndReason.sessionExpired);
      }
      refreshToken = tokens.refreshToken;
    } on CacheException catch (e) {
      return RefreshUnavailable(e);
    }

    try {
      final next = await _refresher.refresh(refreshToken);
      try {
        final saved = await _store.rotate(refreshToken, next);
        if (!saved) {
          // Signed out or switched business while this was in flight.
          return const RefreshRejected(SessionEndReason.sessionExpired);
        }
      } on CacheException catch (e) {
        // The in-memory copy already holds the new pair, so this session
        // keeps working. After a restart the old token is loaded and its
        // reuse ends the session (accepted in f5-auth.md).
        _logger.warning('Could not persist rotated tokens: ${e.message}');
      }
      final access = next.accessToken;
      if (access == null) {
        return const RefreshUnavailable(
          ServerException('Unexpected response from the server.'),
        );
      }
      return RefreshSucceeded(access);
    } on ServerException catch (e) {
      if (e.statusCode != 401) return RefreshUnavailable(e);
      final reason = e.message == _revokedMessage
          ? SessionEndReason.sessionRevoked
          : SessionEndReason.sessionExpired;
      await _clearQuietly();
      _expiry.signal(reason);
      return RefreshRejected(reason);
    } on AppException catch (e) {
      return RefreshUnavailable(e);
    }
  }

  Future<void> _clearQuietly() async {
    try {
      await _store.clear();
    } on CacheException catch (e) {
      _logger.warning('Could not clear tokens: ${e.message}');
    }
  }
}
