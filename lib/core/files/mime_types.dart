/// MIME types for the file kinds the API accepts or returns.
///
/// The API checks an upload's declared type against its signature, so a
/// picked file is sent with the type that matches its extension.
abstract final class MimeTypes {
  static const octetStream = 'application/octet-stream';
  static const pdf = 'application/pdf';

  static const Map<String, String> _byExtension = {
    'pdf': pdf,
    'jpg': 'image/jpeg',
    'jpeg': 'image/jpeg',
    'png': 'image/png',
    'webp': 'image/webp',
    'heic': 'image/heic',
    'gif': 'image/gif',
    'csv': 'text/csv',
    'xlsx': 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    'm4a': 'audio/mp4',
    'mp3': 'audio/mpeg',
    'wav': 'audio/wav',
    'webm': 'audio/webm',
    'ogg': 'audio/ogg',
  };

  /// The type for [fileName]'s extension, or null when it is unknown.
  static String? fromFileName(String fileName) {
    final dot = fileName.lastIndexOf('.');
    if (dot < 0 || dot == fileName.length - 1) return null;
    return _byExtension[fileName.substring(dot + 1).toLowerCase()];
  }
}
