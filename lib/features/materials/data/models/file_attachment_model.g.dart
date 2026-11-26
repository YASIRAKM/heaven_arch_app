// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_attachment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FileAttachmentModel _$FileAttachmentModelFromJson(Map<String, dynamic> json) =>
    _FileAttachmentModel(
      id: json['id'] as String,
      originalFileName: json['originalFileName'] as String,
      contentType: json['contentType'] as String,
      sizeBytes: (json['sizeBytes'] as num).toInt(),
      pageCount: (json['pageCount'] as num?)?.toInt(),
      ownerType: json['ownerType'] as String?,
      ownerId: json['ownerId'] as String?,
      url: json['url'] as String,
      createdAtUtc: const UtcDateTimeConverter().fromJson(
        json['createdAtUtc'] as String,
      ),
    );

Map<String, dynamic> _$FileAttachmentModelToJson(
  _FileAttachmentModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'originalFileName': instance.originalFileName,
  'contentType': instance.contentType,
  'sizeBytes': instance.sizeBytes,
  'pageCount': instance.pageCount,
  'ownerType': instance.ownerType,
  'ownerId': instance.ownerId,
  'url': instance.url,
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
};
