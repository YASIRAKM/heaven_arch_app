// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_meta_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReportMetaModel _$ReportMetaModelFromJson(Map<String, dynamic> json) =>
    _ReportMetaModel(
      from: const DateOnlyConverter().fromJson(json['from'] as String),
      to: const DateOnlyConverter().fromJson(json['to'] as String),
      timeZoneId: json['timeZoneId'] as String,
      currency: json['currency'] as String,
      filters: Map<String, String>.from(json['filters'] as Map),
      includes: (json['includes'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      generatedAtUtc: const UtcDateTimeConverter().fromJson(
        json['generatedAtUtc'] as String,
      ),
    );

Map<String, dynamic> _$ReportMetaModelToJson(_ReportMetaModel instance) =>
    <String, dynamic>{
      'from': const DateOnlyConverter().toJson(instance.from),
      'to': const DateOnlyConverter().toJson(instance.to),
      'timeZoneId': instance.timeZoneId,
      'currency': instance.currency,
      'filters': instance.filters,
      'includes': instance.includes,
      'generatedAtUtc': const UtcDateTimeConverter().toJson(
        instance.generatedAtUtc,
      ),
    };
