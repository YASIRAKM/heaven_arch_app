import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/materials/domain/entities/file_attachment.dart';

part 'file_attachment_model.freezed.dart';
part 'file_attachment_model.g.dart';

/// `AttachmentDto` on the wire.
@freezed
abstract class FileAttachmentModel with _$FileAttachmentModel {
  const factory FileAttachmentModel({
    required String id,
    required String originalFileName,
    required String contentType,
    required int sizeBytes,
    required int? pageCount,
    required String? ownerType,
    required String? ownerId,
    required String url,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
  }) = _FileAttachmentModel;

  const FileAttachmentModel._();

  factory FileAttachmentModel.fromJson(Map<String, dynamic> json) =>
      _$FileAttachmentModelFromJson(json);

  FileAttachment toEntity() => FileAttachment(
    id: id,
    originalFileName: originalFileName,
    contentType: contentType,
    sizeBytes: sizeBytes,
    pageCount: pageCount,
    url: url,
    createdAtUtc: createdAtUtc,
  );
}
