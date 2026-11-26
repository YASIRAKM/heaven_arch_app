// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_statement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorStatementModel _$VendorStatementModelFromJson(
  Map<String, dynamic> json,
) => _VendorStatementModel(
  meta: ReportMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
  vendor: StatementVendorModel.fromJson(json['vendor'] as Map<String, dynamic>),
  ledger: VendorLedgerModel.fromJson(json['ledger'] as Map<String, dynamic>),
  bills: (json['bills'] as List<dynamic>)
      .map((e) => VendorBillLineModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$VendorStatementModelToJson(
  _VendorStatementModel instance,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'vendor': instance.vendor.toJson(),
  'ledger': instance.ledger.toJson(),
  'bills': instance.bills.map((e) => e.toJson()).toList(),
};

_StatementVendorModel _$StatementVendorModelFromJson(
  Map<String, dynamic> json,
) => _StatementVendorModel(
  id: json['id'] as String,
  name: json['name'] as String,
  remainingPayable: const DecimalConverter().fromJson(
    json['remainingPayable'] as Object,
  ),
  contactPerson: json['contactPerson'] as String?,
  phone: json['phone'] as String?,
  category: json['category'] as String?,
  gstin: json['gstin'] as String?,
);

Map<String, dynamic> _$StatementVendorModelToJson(
  _StatementVendorModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'remainingPayable': const DecimalConverter().toJson(
    instance.remainingPayable,
  ),
  'contactPerson': instance.contactPerson,
  'phone': instance.phone,
  'category': instance.category,
  'gstin': instance.gstin,
};

_VendorLedgerModel _$VendorLedgerModelFromJson(Map<String, dynamic> json) =>
    _VendorLedgerModel(
      vendorId: json['vendorId'] as String,
      vendorName: json['vendorName'] as String,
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
      from: const NullableDateOnlyConverter().fromJson(json['from'] as String?),
      to: const NullableDateOnlyConverter().fromJson(json['to'] as String?),
    );

Map<String, dynamic> _$VendorLedgerModelToJson(
  _VendorLedgerModel instance,
) => <String, dynamic>{
  'vendorId': instance.vendorId,
  'vendorName': instance.vendorName,
  'openingPayable': const DecimalConverter().toJson(instance.openingPayable),
  'credits': const DecimalConverter().toJson(instance.credits),
  'debits': const DecimalConverter().toJson(instance.debits),
  'closingPayable': const DecimalConverter().toJson(instance.closingPayable),
  'signConvention': instance.signConvention,
  'entries': instance.entries.map((e) => e.toJson()).toList(),
  'from': const NullableDateOnlyConverter().toJson(instance.from),
  'to': const NullableDateOnlyConverter().toJson(instance.to),
};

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
  isReversed: json['isReversed'] as bool,
  runningPayable: const DecimalConverter().fromJson(
    json['runningPayable'] as Object,
  ),
  projectId: json['projectId'] as String?,
  reversesEntryId: json['reversesEntryId'] as String?,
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
  'isReversed': instance.isReversed,
  'runningPayable': const DecimalConverter().toJson(instance.runningPayable),
  'projectId': instance.projectId,
  'reversesEntryId': instance.reversesEntryId,
};

_VendorBillLineModel _$VendorBillLineModelFromJson(Map<String, dynamic> json) =>
    _VendorBillLineModel(
      billId: json['billId'] as String,
      billNumber: json['billNumber'] as String,
      billDate: const DateOnlyConverter().fromJson(json['billDate'] as String),
      status: json['status'] as String,
      netAmount: const DecimalConverter().fromJson(json['netAmount'] as Object),
      returns: const DecimalConverter().fromJson(json['returns'] as Object),
      projectName: json['projectName'] as String?,
    );

Map<String, dynamic> _$VendorBillLineModelToJson(
  _VendorBillLineModel instance,
) => <String, dynamic>{
  'billId': instance.billId,
  'billNumber': instance.billNumber,
  'billDate': const DateOnlyConverter().toJson(instance.billDate),
  'status': instance.status,
  'netAmount': const DecimalConverter().toJson(instance.netAmount),
  'returns': const DecimalConverter().toJson(instance.returns),
  'projectName': instance.projectName,
};
