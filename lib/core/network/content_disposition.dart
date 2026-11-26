import 'dart:convert';

/// Reads the file name from a `Content-Disposition` header, as ASP.NET Core's
/// `File(content, type, name)` writes it:
/// `attachment; filename=quote.pdf; filename*=UTF-8''quote.pdf`.
abstract final class ContentDisposition {
  /// The RFC 5987 `filename*` when present (it carries non-ASCII names),
  /// else the plain `filename`. Null when the header names no file.
  static String? fileName(String? header) {
    if (header == null) return null;
    String? plain;
    String? extended;
    for (final part in header.split(';')) {
      final eq = part.indexOf('=');
      if (eq < 0) continue;
      final key = part.substring(0, eq).trim().toLowerCase();
      final value = part.substring(eq + 1).trim();
      if (key == 'filename*') {
        extended = _decodeExtended(value);
      } else if (key == 'filename') {
        plain = _unquote(value);
      }
    }
    final name = extended ?? plain;
    return name == null || name.isEmpty ? null : _baseName(name);
  }

  static String? _decodeExtended(String value) {
    final quote = value.indexOf("''");
    if (quote < 0) return null;
    return _percentDecode(value.substring(quote + 2));
  }

  // `Uri.decodeComponent` throws on a stray `%` or bad UTF-8; a malformed
  // header must not fail the download, so decode leniently instead.
  static String _percentDecode(String encoded) {
    final bytes = <int>[];
    for (var i = 0; i < encoded.length; i++) {
      final hex = i + 2 < encoded.length && encoded[i] == '%'
          ? int.tryParse(encoded.substring(i + 1, i + 3), radix: 16)
          : null;
      if (hex != null) {
        bytes.add(hex);
        i += 2;
      } else {
        bytes.addAll(utf8.encode(encoded[i]));
      }
    }
    return utf8.decode(bytes, allowMalformed: true);
  }

  static String _unquote(String value) =>
      value.length >= 2 && value.startsWith('"') && value.endsWith('"')
      ? value.substring(1, value.length - 1)
      : value;

  // A name is only a suggestion for the save dialog; never let it carry a
  // directory.
  static String _baseName(String name) => name.split(RegExp(r'[\\/]')).last;
}
