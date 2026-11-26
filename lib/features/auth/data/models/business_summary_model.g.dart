// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BusinessSummaryModel _$BusinessSummaryModelFromJson(
  Map<String, dynamic> json,
) => _BusinessSummaryModel(
  id: json['id'] as String,
  name: json['name'] as String,
  currency: json['currency'] as String,
  timeZoneId: json['timeZoneId'] as String,
);

Map<String, dynamic> _$BusinessSummaryModelToJson(
  _BusinessSummaryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'currency': instance.currency,
  'timeZoneId': instance.timeZoneId,
};
