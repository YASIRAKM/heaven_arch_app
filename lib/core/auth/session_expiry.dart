import 'dart:async';

/// Why the app ended a session without the user asking.
enum SessionEndReason {
  /// The refresh token expired or the server rejected it.
  sessionExpired,

  /// The server saw a rotated-away refresh token being reused and revoked
  /// the whole family (`AuthService.RefreshAsync`).
  sessionRevoked,
}

/// Broadcast signal from the network layer to the session owner (the auth
/// feature). It breaks the provider cycle session → repository → Dio →
/// interceptor → session.
final class SessionExpiry {
  final _events = StreamController<SessionEndReason>.broadcast();

  /// Emits once per forced sign-out.
  Stream<SessionEndReason> get events => _events.stream;

  void signal(SessionEndReason reason) {
    if (!_events.isClosed) _events.add(reason);
  }

  Future<void> dispose() => _events.close();
}
