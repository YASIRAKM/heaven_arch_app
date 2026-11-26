/// Why a request failed before a server response arrived.
///
/// The user-facing text for each kind is chosen in one place
/// (`shared/error/failure_message.dart`), so transport library messages such
/// as Dio's never reach the screen.
enum NetworkErrorKind {
  /// No connection, DNS failure, refused or reset connection.
  noConnection,

  /// Connect, send or receive took longer than the configured timeout.
  timeout,

  /// The server's TLS certificate was rejected.
  badCertificate,

  /// The request was cancelled by the app before it completed.
  cancelled,
}
