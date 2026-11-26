// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_ledger_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorLedgerModel _$VendorLedgerModelFromJson(Map<String, dynamic> json) =>
    _VendorLedgerModel(
      vendorId: json['vendorId'] as String,
      vendorName: json['vendorName'] as String,
      from: const NullableDateOnlyConverter().fromJson(json['from'] as String?),
      to: const NullableDateOnlyConverter().fromJson(json['to'] as String?),
      openingPayable: const DecimalConverter().fromJson(
        json['openingPayable'] as Object,
      ),
      credits: const DecimalConverter().fromJson(json['credits'] as Object),
      debits: const DecimalConverter().fromJson(json['debits'] as Object),
      closingPayable: const DecimalConverter().fromJson(
        json['closingPayable'] as Object,
      ),
      signConvention: json['signConvention'] as String,
      entries: (json['entries'] as List<dynamic>)
          .map(
            (e) => VendorLedgerEntryModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$VendorLedgerModelToJson(
  _VendorLedgerModel instance,
) => <String, dynamic>{
  'vendorId': instance.vendorId,
  'vendorName': instance.vendorName,
  'from': const NullableDateOnlyConverter().toJson(instance.from),
  'to': const NullableDateOnlyConverter().toJson(instance.to),
  'openingPayable': const DecimalConverter().toJson(instance.openingPayable),
  'credits': const DecimalConverter().toJson(instance.credits),
  'debits': const DecimalConverter().toJson(instance.debits),
  'closingPayable': const DecimalConverter().toJson(instance.closingPayable),
  'signConvention': instance.signConvention,
  'entries': instance.entries.map((e) => e.toJson()).toList(),
};
