// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share_link_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShareLinkModel _$ShareLinkModelFromJson(Map<String, dynamic> json) =>
    _ShareLinkModel(
      id: json['id'] as String,
      url: json['url'] as String,
      expiresAtUtc: const UtcDateTimeConverter().fromJson(
        json['expiresAtUtc'] as String,
      ),
      downloadCount: (json['downloadCount'] as num).toInt(),
      label: json['label'] as String?,
      exportId: json['exportId'] as String?,
      attachmentId: json['attachmentId'] as String?,
      revokedAtUtc: const NullableUtcDateTimeConverter().fromJson(
        json['revokedAtUtc'] as String?,
      ),
    );

Map<String, dynamic> _$ShareLinkModelToJson(
  _ShareLinkModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'url': instance.url,
  'expiresAtUtc': const UtcDateTimeConverter().toJson(instance.expiresAtUtc),
  'downloadCount': instance.downloadCount,
  'label': instance.label,
  'exportId': instance.exportId,
  'attachmentId': instance.attachmentId,
  'revokedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.revokedAtUtc,
  ),
};

_ShareRequestModel _$ShareRequestModelFromJson(Map<String, dynamic> json) =>
    _ShareRequestModel(
      exportId: json['exportId'] as String?,
      attachmentId: json['attachmentId'] as String?,
      expiresInHours: (json['expiresInHours'] as num?)?.toInt(),
      label: json['label'] as String?,
    );

Map<String, dynamic> _$ShareRequestModelToJson(_ShareRequestModel instance) =>
    <String, dynamic>{
      'exportId': instance.exportId,
      'attachmentId': instance.attachmentId,
      'expiresInHours': instance.expiresInHours,
      'label': instance.label,
    };
