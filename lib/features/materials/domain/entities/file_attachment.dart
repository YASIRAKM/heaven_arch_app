import 'package:freezed_annotation/freezed_annotation.dart';

part 'file_attachment.freezed.dart';

/// `AttachmentDto`: a stored bill photo or PDF. [url] is signed and
/// expires, so it is never stored.
@freezed
abstract class FileAttachment with _$FileAttachment {
  const factory FileAttachment({
    required String id,
    required String originalFileName,
    required String contentType,
    required int sizeBytes,
    required int? pageCount,
    required String url,
    required DateTime createdAtUtc,
  }) = _FileAttachment;
}
