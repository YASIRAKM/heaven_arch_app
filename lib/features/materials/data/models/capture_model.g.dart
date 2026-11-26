// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'capture_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CaptureModel _$CaptureModelFromJson(
  Map<String, dynamic> json,
) => _CaptureModel(
  id: json['id'] as String,
  mode: json['mode'] as String,
  target: json['target'] as String,
  state: json['state'] as String,
  projectId: json['projectId'] as String?,
  vendorId: json['vendorId'] as String?,
  transcript: json['transcript'] as String?,
  provider: json['provider'] as String?,
  confidence: const NullableDecimalConverter().fromJson(json['confidence']),
  processingError: json['processingError'] as String?,
  original: json['original'] == null
      ? null
      : CaptureDraftModel.fromJson(json['original'] as Map<String, dynamic>),
  reviewed: json['reviewed'] == null
      ? null
      : CaptureDraftModel.fromJson(json['reviewed'] as Map<String, dynamic>),
  reviewedNetAmount: const NullableDecimalConverter().fromJson(
    json['reviewedNetAmount'],
  ),
  attachments: (json['attachments'] as List<dynamic>)
      .map((e) => FileAttachmentModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  reviewerUserId: json['reviewerUserId'] as String?,
  reviewedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['reviewedAtUtc'] as String?,
  ),
  confirmedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['confirmedAtUtc'] as String?,
  ),
  rejectedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['rejectedAtUtc'] as String?,
  ),
  rejectReason: json['rejectReason'] as String?,
  resultMaterialBillId: json['resultMaterialBillId'] as String?,
  resultExpenseId: json['resultExpenseId'] as String?,
  createdAtUtc: const UtcDateTimeConverter().fromJson(
    json['createdAtUtc'] as String,
  ),
);

Map<String, dynamic> _$CaptureModelToJson(
  _CaptureModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'mode': instance.mode,
  'target': instance.target,
  'state': instance.state,
  'projectId': instance.projectId,
  'vendorId': instance.vendorId,
  'transcript': instance.transcript,
  'provider': instance.provider,
  'confidence': const NullableDecimalConverter().toJson(instance.confidence),
  'processingError': instance.processingError,
  'original': instance.original?.toJson(),
  'reviewed': instance.reviewed?.toJson(),
  'reviewedNetAmount': const NullableDecimalConverter().toJson(
    instance.reviewedNetAmount,
  ),
  'attachments': instance.attachments.map((e) => e.toJson()).toList(),
  'reviewerUserId': instance.reviewerUserId,
  'reviewedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.reviewedAtUtc,
  ),
  'confirmedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.confirmedAtUtc,
  ),
  'rejectedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.rejectedAtUtc,
  ),
  'rejectReason': instance.rejectReason,
  'resultMaterialBillId': instance.resultMaterialBillId,
  'resultExpenseId': instance.resultExpenseId,
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
};
