// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_lookup_option_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReportLookupOptionModel _$ReportLookupOptionModelFromJson(
  Map<String, dynamic> json,
) => _ReportLookupOptionModel(
  id: json['id'] as String,
  label: json['label'] as String,
  detail: json['detail'] as String?,
  isArchived: json['isArchived'] as bool? ?? false,
);

Map<String, dynamic> _$ReportLookupOptionModelToJson(
  _ReportLookupOptionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'detail': instance.detail,
  'isArchived': instance.isArchived,
};
