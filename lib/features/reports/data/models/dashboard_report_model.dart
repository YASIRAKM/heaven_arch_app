import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/reports/data/models/report_meta_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';

part 'dashboard_report_model.freezed.dart';
part 'dashboard_report_model.g.dart';

/// Wire form of `DashboardDto`.
@freezed
abstract class DashboardReportModel with _$DashboardReportModel {
  const factory DashboardReportModel({
    required ReportMetaModel meta,
    required int activeProjects,
    required int closedProjects,
    @DecimalConverter() required Decimal approvedQuotationValue,
    @DecimalConverter() required Decimal clientAdvancesReceived,
    @DecimalConverter() required Decimal materialCostNet,
    @DecimalConverter() required Decimal laborPaid,
    @DecimalConverter() required Decimal siteExpenses,
    @DecimalConverter() required Decimal overheadExpenses,
    @DecimalConverter() required Decimal assetPurchases,
    @DecimalConverter() required Decimal vehicleIncome,
    @DecimalConverter() required Decimal vehicleExpenses,
    @DecimalConverter() required Decimal cashInflows,
    @DecimalConverter() required Decimal cashOutflows,
    @DecimalConverter() required Decimal cashClosingBalance,
    @DecimalConverter() required Decimal vendorPayablesOutstanding,
    @DecimalConverter() required Decimal payrollPending,
    required int capturesAwaitingReview,
    required int billsAwaitingPosting,
    @DecimalConverter() required Decimal profitLoss,
    required List<ReportActivityModel> recentActivity,
  }) = _DashboardReportModel;

  const DashboardReportModel._();

  factory DashboardReportModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardReportModelFromJson(json);

  DashboardReport toEntity() => DashboardReport(
    meta: meta.toEntity(),
    activeProjects: activeProjects,
    closedProjects: closedProjects,
    approvedQuotationValue: approvedQuotationValue,
    clientAdvancesReceived: clientAdvancesReceived,
    materialCostNet: materialCostNet,
    laborPaid: laborPaid,
    siteExpenses: siteExpenses,
    overheadExpenses: overheadExpenses,
    assetPurchases: assetPurchases,
    vehicleIncome: vehicleIncome,
    vehicleExpenses: vehicleExpenses,
    cashInflows: cashInflows,
    cashOutflows: cashOutflows,
    cashClosingBalance: cashClosingBalance,
    vendorPayablesOutstanding: vendorPayablesOutstanding,
    payrollPending: payrollPending,
    capturesAwaitingReview: capturesAwaitingReview,
    billsAwaitingPosting: billsAwaitingPosting,
    profitLoss: profitLoss,
    recentActivity: [for (final row in recentActivity) row.toEntity()],
  );
}

/// Wire form of `ActivityRow`.
@freezed
abstract class ReportActivityModel with _$ReportActivityModel {
  const factory ReportActivityModel({
    @UtcDateTimeConverter() required DateTime atUtc,
    required String action,
    required String entityType,
    required String entityId,
    String? actorUserId,
    String? reason,
  }) = _ReportActivityModel;

  const ReportActivityModel._();

  factory ReportActivityModel.fromJson(Map<String, dynamic> json) =>
      _$ReportActivityModelFromJson(json);

  ReportActivity toEntity() => ReportActivity(
    atUtc: atUtc,
    action: action,
    entityType: entityType,
    entityId: entityId,
    actorUserId: actorUserId,
    reason: reason,
  );
}
