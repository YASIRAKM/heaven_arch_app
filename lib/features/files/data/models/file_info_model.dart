import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/files/domain/entities/file_info.dart';

/// Wire form of `AttachmentDto(Id, OriginalFileName, ContentType, SizeBytes,
/// PageCount, OwnerType, OwnerId, Url, CreatedAtUtc)`.
///
/// [url] is the server-relative signed link (`/api/v1/files/{id}?token=…`).
/// It stays in the data layer and is never logged or stored.
final class FileInfoModel {
  const FileInfoModel({
    required this.id,
    required this.originalFileName,
    required this.contentType,
    required this.sizeBytes,
    required this.ownerType,
    required this.url,
    required this.createdAtUtc,
    this.pageCount,
    this.ownerId,
  });

  factory FileInfoModel.fromJson(Json json) => FileInfoModel(
    id: json.str('id'),
    originalFileName: json.str('originalFileName'),
    contentType: json.str('contentType'),
    sizeBytes: json.integer('sizeBytes'),
    pageCount: json.integerOrNull('pageCount'),
    ownerType: json.str('ownerType'),
    ownerId: json.strOrNull('ownerId'),
    url: json.str('url'),
    createdAtUtc: json.utc('createdAtUtc'),
  );

  final String id;
  final String originalFileName;
  final String contentType;
  final int sizeBytes;
  final int? pageCount;
  final String ownerType;
  final String? ownerId;
  final String url;
  final DateTime createdAtUtc;

  Json toJson() => {
    'id': id,
    'originalFileName': originalFileName,
    'contentType': contentType,
    'sizeBytes': sizeBytes,
    'pageCount': pageCount,
    'ownerType': ownerType,
    'ownerId': ownerId,
    'url': url,
    'createdAtUtc': const UtcDateTimeConverter().toJson(createdAtUtc),
  };

  FileInfo toEntity() => FileInfo(
    id: id,
    originalFileName: originalFileName,
    contentType: contentType,
    sizeBytes: sizeBytes,
    pageCount: pageCount,
    ownerType: ownerType,
    ownerId: ownerId,
    createdAtUtc: createdAtUtc,
  );
}
