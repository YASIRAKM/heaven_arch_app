// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cashbook_report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CashbookReportModel _$CashbookReportModelFromJson(Map<String, dynamic> json) =>
    _CashbookReportModel(
      meta: ReportMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
      cashbook: CashbookModel.fromJson(
        json['cashbook'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$CashbookReportModelToJson(
  _CashbookReportModel instance,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'cashbook': instance.cashbook.toJson(),
};

_CashbookModel _$CashbookModelFromJson(Map<String, dynamic> json) =>
    _CashbookModel(
      from: const DateOnlyConverter().fromJson(json['from'] as String),
      to: const DateOnlyConverter().fromJson(json['to'] as String),
      opening: const DecimalConverter().fromJson(json['opening'] as Object),
      inflows: const DecimalConverter().fromJson(json['inflows'] as Object),
      outflows: const DecimalConverter().fromJson(json['outflows'] as Object),
      closing: const DecimalConverter().fromJson(json['closing'] as Object),
      rule: json['rule'] as String,
      accounts: (json['accounts'] as List<dynamic>)
          .map(
            (e) =>
                CashbookAccountSummaryModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      entries: (json['entries'] as List<dynamic>)
          .map((e) => CashbookEntryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      accountId: json['accountId'] as String?,
    );

Map<String, dynamic> _$CashbookModelToJson(_CashbookModel instance) =>
    <String, dynamic>{
      'from': const DateOnlyConverter().toJson(instance.from),
      'to': const DateOnlyConverter().toJson(instance.to),
      'opening': const DecimalConverter().toJson(instance.opening),
      'inflows': const DecimalConverter().toJson(instance.inflows),
      'outflows': const DecimalConverter().toJson(instance.outflows),
      'closing': const DecimalConverter().toJson(instance.closing),
      'rule': instance.rule,
      'accounts': instance.accounts.map((e) => e.toJson()).toList(),
      'entries': instance.entries.map((e) => e.toJson()).toList(),
      'accountId': instance.accountId,
    };

_CashbookAccountSummaryModel _$CashbookAccountSummaryModelFromJson(
  Map<String, dynamic> json,
) => _CashbookAccountSummaryModel(
  accountId: json['accountId'] as String,
  name: json['name'] as String,
  type: json['type'] as String,
  opening: const DecimalConverter().fromJson(json['opening'] as Object),
  inflows: const DecimalConverter().fromJson(json['inflows'] as Object),
  outflows: const DecimalConverter().fromJson(json['outflows'] as Object),
  closing: const DecimalConverter().fromJson(json['closing'] as Object),
);

Map<String, dynamic> _$CashbookAccountSummaryModelToJson(
  _CashbookAccountSummaryModel instance,
) => <String, dynamic>{
  'accountId': instance.accountId,
  'name': instance.name,
  'type': instance.type,
  'opening': const DecimalConverter().toJson(instance.opening),
  'inflows': const DecimalConverter().toJson(instance.inflows),
  'outflows': const DecimalConverter().toJson(instance.outflows),
  'closing': const DecimalConverter().toJson(instance.closing),
};

_CashbookEntryModel _$CashbookEntryModelFromJson(Map<String, dynamic> json) =>
    _CashbookEntryModel(
      id: json['id'] as String,
      entryDate: const DateOnlyConverter().fromJson(
        json['entryDate'] as String,
      ),
      accountId: json['accountId'] as String,
      accountName: json['accountName'] as String,
      direction: json['direction'] as String,
      amount: const DecimalConverter().fromJson(json['amount'] as Object),
      description: json['description'] as String,
      sourceType: json['sourceType'] as String,
      sourceId: json['sourceId'] as String,
      reconciliationState: json['reconciliationState'] as String,
      isReversed: json['isReversed'] as bool,
      projectId: json['projectId'] as String?,
      reversesEntryId: json['reversesEntryId'] as String?,
    );

Map<String, dynamic> _$CashbookEntryModelToJson(_CashbookEntryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'entryDate': const DateOnlyConverter().toJson(instance.entryDate),
      'accountId': instance.accountId,
      'accountName': instance.accountName,
      'direction': instance.direction,
      'amount': const DecimalConverter().toJson(instance.amount),
      'description': instance.description,
      'sourceType': instance.sourceType,
      'sourceId': instance.sourceId,
      'reconciliationState': instance.reconciliationState,
      'isReversed': instance.isReversed,
      'projectId': instance.projectId,
      'reversesEntryId': instance.reversesEntryId,
    };
