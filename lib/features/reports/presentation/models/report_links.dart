/// Makes a server-relative link (`/api/v1/files/...?token=...`) absolute
/// against the configured API base URL, so it can be copied and opened
/// outside the app. An absolute link is returned unchanged.
///
/// The link is never stored: signed download links expire after 30 minutes
/// and are fetched fresh (`GET /exports/{id}`).
String resolveApiLink(String apiBaseUrl, String link) {
  final parsed = Uri.tryParse(link);
  if (parsed == null) return link;
  if (parsed.hasScheme) return link;
  final base = Uri.tryParse(apiBaseUrl);
  if (base == null || !base.hasScheme) return link;
  return base.resolveUri(parsed).toString();
}
