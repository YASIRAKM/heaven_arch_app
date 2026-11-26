import 'package:freezed_annotation/freezed_annotation.dart';

part 'file_info.freezed.dart';

/// A stored file's metadata (`AttachmentDto` in
/// `Features/Files/AttachmentService.cs`).
///
/// The DTO's signed `url` is deliberately not kept here: it expires after
/// 30 minutes, so the data layer fetches a fresh one each time the file is
/// opened instead of letting a stale link travel through the app.
@freezed
abstract class FileInfo with _$FileInfo {
  const factory FileInfo({
    required String id,
    required String originalFileName,
    required String contentType,
    required int sizeBytes,
    required String ownerType,
    required DateTime createdAtUtc,
    int? pageCount,
    String? ownerId,
  }) = _FileInfo;

  const FileInfo._();

  bool get isPdf => contentType.toLowerCase() == 'application/pdf';

  bool get isImage => contentType.toLowerCase().startsWith('image/');
}
