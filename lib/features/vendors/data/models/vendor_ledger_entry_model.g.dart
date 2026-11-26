// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_ledger_entry_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorLedgerEntryModel _$VendorLedgerEntryModelFromJson(
  Map<String, dynamic> json,
) => _VendorLedgerEntryModel(
  id: json['id'] as String,
  entryDate: const DateOnlyConverter().fromJson(json['entryDate'] as String),
  direction: json['direction'] as String,
  kind: json['kind'] as String,
  amount: const DecimalConverter().fromJson(json['amount'] as Object),
  description: json['description'] as String,
  sourceType: json['sourceType'] as String,
  sourceId: json['sourceId'] as String,
  projectId: json['projectId'] as String?,
  reversesEntryId: json['reversesEntryId'] as String?,
  isReversed: json['isReversed'] as bool,
  runningPayable: const DecimalConverter().fromJson(
    json['runningPayable'] as Object,
  ),
);

Map<String, dynamic> _$VendorLedgerEntryModelToJson(
  _VendorLedgerEntryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'entryDate': const DateOnlyConverter().toJson(instance.entryDate),
  'direction': instance.direction,
  'kind': instance.kind,
  'amount': const DecimalConverter().toJson(instance.amount),
  'description': instance.description,
  'sourceType': instance.sourceType,
  'sourceId': instance.sourceId,
  'projectId': instance.projectId,
  'reversesEntryId': instance.reversesEntryId,
  'isReversed': instance.isReversed,
  'runningPayable': const DecimalConverter().toJson(instance.runningPayable),
};
