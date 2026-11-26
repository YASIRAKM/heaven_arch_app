import 'package:heavens_architecture/core/error/exceptions.dart';

/// Makes a server-relative link (`/api/v1/files/{id}?token=…`) absolute
/// against the configured API base URL so it can be opened outside the app.
///
/// The same rule as the reports feature's `resolveApiLink` (tracker open
/// question A4 covers an API behind a different public host). A shared
/// helper in `core/` is a follow-up; features may not import each other's
/// presentation code.
final class ApiLinkResolver {
  const ApiLinkResolver(this._apiBaseUrl);

  final String _apiBaseUrl;

  /// Throws [ServerException] when the server sent something that is not a
  /// link, so `guard()` reports a malformed response.
  Uri resolve(String link) {
    final parsed = Uri.tryParse(link);
    if (parsed == null || link.trim().isEmpty) {
      throw const ServerException('Unexpected response from the server.');
    }
    if (parsed.hasScheme) return parsed;
    final base = Uri.tryParse(_apiBaseUrl);
    if (base == null || !base.hasScheme) {
      throw const ServerException('Unexpected response from the server.');
    }
    return base.resolveUri(parsed);
  }
}
