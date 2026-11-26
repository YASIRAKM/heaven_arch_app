import 'package:heavens_architecture/features/files/domain/entities/file_info.dart';

/// Display text for files. Presentation only.
abstract final class FileLabels {
  /// `202 B`, `12.4 KB`, `3.1 MB` (binary units, one decimal above bytes).
  static String size(int bytes) {
    if (bytes < 1024) return '$bytes B';
    const units = ['KB', 'MB', 'GB'];
    var value = bytes / 1024;
    var unit = 0;
    while (value >= 1024 && unit < units.length - 1) {
      value /= 1024;
      unit++;
    }
    return '${value.toStringAsFixed(1)} ${units[unit]}';
  }

  /// `PDF · 1 page`, `Image`, or the raw content type.
  static String kind(FileInfo info) {
    final pages = info.pageCount;
    if (info.isPdf) {
      if (pages == null) return 'PDF';
      return 'PDF · $pages ${pages == 1 ? 'page' : 'pages'}';
    }
    if (info.isImage) return 'Image (${info.contentType})';
    return info.contentType;
  }

  /// `ProjectAttachment` → `Project attachment`. The owner types are server
  /// strings, not a closed set, so they are split rather than mapped.
  static String ownerType(String value) {
    final words = value
        .replaceAllMapped(RegExp('(?<=[a-z0-9])([A-Z])'), (m) => ' ${m[1]}')
        .trim();
    if (words.isEmpty) return value;
    return words[0].toUpperCase() + words.substring(1).toLowerCase();
  }
}
