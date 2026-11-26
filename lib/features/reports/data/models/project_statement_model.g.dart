// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_statement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProjectStatementModel _$ProjectStatementModelFromJson(
  Map<String, dynamic> json,
) => _ProjectStatementModel(
  meta: ReportMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
  project: StatementProjectModel.fromJson(
    json['project'] as Map<String, dynamic>,
  ),
  ledger: ProjectLedgerModel.fromJson(json['ledger'] as Map<String, dynamic>),
  byKind: (json['byKind'] as List<dynamic>)
      .map((e) => LedgerKindTotalModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProjectStatementModelToJson(
  _ProjectStatementModel instance,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'project': instance.project.toJson(),
  'ledger': instance.ledger.toJson(),
  'byKind': instance.byKind.map((e) => e.toJson()).toList(),
};

_StatementProjectModel _$StatementProjectModelFromJson(
  Map<String, dynamic> json,
) => _StatementProjectModel(
  id: json['id'] as String,
  clientId: json['clientId'] as String,
  clientName: json['clientName'] as String,
  name: json['name'] as String,
  status: json['status'] as String,
  siteAddress: json['siteAddress'] as String?,
  place: json['place'] as String?,
  startDate: const NullableDateOnlyConverter().fromJson(
    json['startDate'] as String?,
  ),
  endDate: const NullableDateOnlyConverter().fromJson(
    json['endDate'] as String?,
  ),
);

Map<String, dynamic> _$StatementProjectModelToJson(
  _StatementProjectModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'clientId': instance.clientId,
  'clientName': instance.clientName,
  'name': instance.name,
  'status': instance.status,
  'siteAddress': instance.siteAddress,
  'place': instance.place,
  'startDate': const NullableDateOnlyConverter().toJson(instance.startDate),
  'endDate': const NullableDateOnlyConverter().toJson(instance.endDate),
};

_ProjectLedgerModel _$ProjectLedgerModelFromJson(Map<String, dynamic> json) =>
    _ProjectLedgerModel(
      projectId: json['projectId'] as String,
      projectName: json['projectName'] as String,
      opening: const DecimalConverter().fromJson(json['opening'] as Object),
      credits: const DecimalConverter().fromJson(json['credits'] as Object),
      debits: const DecimalConverter().fromJson(json['debits'] as Object),
      closing: const DecimalConverter().fromJson(json['closing'] as Object),
      signConvention: json['signConvention'] as String,
      entries: (json['entries'] as List<dynamic>)
          .map(
            (e) => ProjectLedgerEntryModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      from: const NullableDateOnlyConverter().fromJson(json['from'] as String?),
      to: const NullableDateOnlyConverter().fromJson(json['to'] as String?),
    );

Map<String, dynamic> _$ProjectLedgerModelToJson(_ProjectLedgerModel instance) =>
    <String, dynamic>{
      'projectId': instance.projectId,
      'projectName': instance.projectName,
      'opening': const DecimalConverter().toJson(instance.opening),
      'credits': const DecimalConverter().toJson(instance.credits),
      'debits': const DecimalConverter().toJson(instance.debits),
      'closing': const DecimalConverter().toJson(instance.closing),
      'signConvention': instance.signConvention,
      'entries': instance.entries.map((e) => e.toJson()).toList(),
      'from': const NullableDateOnlyConverter().toJson(instance.from),
      'to': const NullableDateOnlyConverter().toJson(instance.to),
    };

_ProjectLedgerEntryModel _$ProjectLedgerEntryModelFromJson(
  Map<String, dynamic> json,
) => _ProjectLedgerEntryModel(
  id: json['id'] as String,
  entryDate: const DateOnlyConverter().fromJson(json['entryDate'] as String),
  direction: json['direction'] as String,
  kind: json['kind'] as String,
  amount: const DecimalConverter().fromJson(json['amount'] as Object),
  description: json['description'] as String,
  sourceType: json['sourceType'] as String,
  sourceId: json['sourceId'] as String,
  isReversed: json['isReversed'] as bool,
  runningBalance: const DecimalConverter().fromJson(
    json['runningBalance'] as Object,
  ),
  reversesEntryId: json['reversesEntryId'] as String?,
);

Map<String, dynamic> _$ProjectLedgerEntryModelToJson(
  _ProjectLedgerEntryModel instance,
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
  'runningBalance': const DecimalConverter().toJson(instance.runningBalance),
  'reversesEntryId': instance.reversesEntryId,
};

_LedgerKindTotalModel _$LedgerKindTotalModelFromJson(
  Map<String, dynamic> json,
) => _LedgerKindTotalModel(
  kind: json['kind'] as String,
  credits: const DecimalConverter().fromJson(json['credits'] as Object),
  debits: const DecimalConverter().fromJson(json['debits'] as Object),
  count: (json['count'] as num).toInt(),
);

Map<String, dynamic> _$LedgerKindTotalModelToJson(
  _LedgerKindTotalModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'credits': const DecimalConverter().toJson(instance.credits),
  'debits': const DecimalConverter().toJson(instance.debits),
  'count': instance.count,
};
