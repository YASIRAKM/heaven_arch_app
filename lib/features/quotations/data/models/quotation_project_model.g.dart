// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_project_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuotationProjectModel _$QuotationProjectModelFromJson(
  Map<String, dynamic> json,
) => _QuotationProjectModel(
  id: json['id'] as String,
  name: json['name'] as String,
  clientName: json['clientName'] as String,
  status: json['status'] as String?,
);

Map<String, dynamic> _$QuotationProjectModelToJson(
  _QuotationProjectModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'clientName': instance.clientName,
  'status': instance.status,
};
