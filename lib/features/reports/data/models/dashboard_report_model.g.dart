// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardReportModel _$DashboardReportModelFromJson(
  Map<String, dynamic> json,
) => _DashboardReportModel(
  meta: ReportMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
  activeProjects: (json['activeProjects'] as num).toInt(),
  closedProjects: (json['closedProjects'] as num).toInt(),
  approvedQuotationValue: const DecimalConverter().fromJson(
    json['approvedQuotationValue'] as Object,
  ),
  clientAdvancesReceived: const DecimalConverter().fromJson(
    json['clientAdvancesReceived'] as Object,
  ),
  materialCostNet: const DecimalConverter().fromJson(
    json['materialCostNet'] as Object,
  ),
  laborPaid: const DecimalConverter().fromJson(json['laborPaid'] as Object),
  siteExpenses: const DecimalConverter().fromJson(
    json['siteExpenses'] as Object,
  ),
  overheadExpenses: const DecimalConverter().fromJson(
    json['overheadExpenses'] as Object,
  ),
  assetPurchases: const DecimalConverter().fromJson(
    json['assetPurchases'] as Object,
  ),
  vehicleIncome: const DecimalConverter().fromJson(
    json['vehicleIncome'] as Object,
  ),
  vehicleExpenses: const DecimalConverter().fromJson(
    json['vehicleExpenses'] as Object,
  ),
  cashInflows: const DecimalConverter().fromJson(json['cashInflows'] as Object),
  cashOutflows: const DecimalConverter().fromJson(
    json['cashOutflows'] as Object,
  ),
  cashClosingBalance: const DecimalConverter().fromJson(
    json['cashClosingBalance'] as Object,
  ),
  vendorPayablesOutstanding: const DecimalConverter().fromJson(
    json['vendorPayablesOutstanding'] as Object,
  ),
  payrollPending: const DecimalConverter().fromJson(
    json['payrollPending'] as Object,
  ),
  capturesAwaitingReview: (json['capturesAwaitingReview'] as num).toInt(),
  billsAwaitingPosting: (json['billsAwaitingPosting'] as num).toInt(),
  profitLoss: const DecimalConverter().fromJson(json['profitLoss'] as Object),
  recentActivity: (json['recentActivity'] as List<dynamic>)
      .map((e) => ReportActivityModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DashboardReportModelToJson(
  _DashboardReportModel instance,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'activeProjects': instance.activeProjects,
  'closedProjects': instance.closedProjects,
  'approvedQuotationValue': const DecimalConverter().toJson(
    instance.approvedQuotationValue,
  ),
  'clientAdvancesReceived': const DecimalConverter().toJson(
    instance.clientAdvancesReceived,
  ),
  'materialCostNet': const DecimalConverter().toJson(instance.materialCostNet),
  'laborPaid': const DecimalConverter().toJson(instance.laborPaid),
  'siteExpenses': const DecimalConverter().toJson(instance.siteExpenses),
  'overheadExpenses': const DecimalConverter().toJson(
    instance.overheadExpenses,
  ),
  'assetPurchases': const DecimalConverter().toJson(instance.assetPurchases),
  'vehicleIncome': const DecimalConverter().toJson(instance.vehicleIncome),
  'vehicleExpenses': const DecimalConverter().toJson(instance.vehicleExpenses),
  'cashInflows': const DecimalConverter().toJson(instance.cashInflows),
  'cashOutflows': const DecimalConverter().toJson(instance.cashOutflows),
  'cashClosingBalance': const DecimalConverter().toJson(
    instance.cashClosingBalance,
  ),
  'vendorPayablesOutstanding': const DecimalConverter().toJson(
    instance.vendorPayablesOutstanding,
  ),
  'payrollPending': const DecimalConverter().toJson(instance.payrollPending),
  'capturesAwaitingReview': instance.capturesAwaitingReview,
  'billsAwaitingPosting': instance.billsAwaitingPosting,
  'profitLoss': const DecimalConverter().toJson(instance.profitLoss),
  'recentActivity': instance.recentActivity.map((e) => e.toJson()).toList(),
};

_ReportActivityModel _$ReportActivityModelFromJson(Map<String, dynamic> json) =>
    _ReportActivityModel(
      atUtc: const UtcDateTimeConverter().fromJson(json['atUtc'] as String),
      action: json['action'] as String,
      entityType: json['entityType'] as String,
      entityId: json['entityId'] as String,
      actorUserId: json['actorUserId'] as String?,
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$ReportActivityModelToJson(
  _ReportActivityModel instance,
) => <String, dynamic>{
  'atUtc': const UtcDateTimeConverter().toJson(instance.atUtc),
  'action': instance.action,
  'entityType': instance.entityType,
  'entityId': instance.entityId,
  'actorUserId': instance.actorUserId,
  'reason': instance.reason,
};
