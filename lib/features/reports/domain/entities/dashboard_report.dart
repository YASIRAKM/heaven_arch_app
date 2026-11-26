import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';

part 'dashboard_report.freezed.dart';

/// The business summary (`DashboardDto`). Every figure is computed by the
/// server; the app shows it as sent.
@freezed
abstract class DashboardReport with _$DashboardReport {
  const factory DashboardReport({
    required ReportMeta meta,
    required int activeProjects,
    required int closedProjects,
    required Decimal approvedQuotationValue,
    required Decimal clientAdvancesReceived,
    required Decimal materialCostNet,
    required Decimal laborPaid,
    required Decimal siteExpenses,
    required Decimal overheadExpenses,
    required Decimal assetPurchases,
    required Decimal vehicleIncome,
    required Decimal vehicleExpenses,
    required Decimal cashInflows,
    required Decimal cashOutflows,
    required Decimal cashClosingBalance,
    required Decimal vendorPayablesOutstanding,
    required Decimal payrollPending,
    required int capturesAwaitingReview,
    required int billsAwaitingPosting,
    required Decimal profitLoss,
    required List<ReportActivity> recentActivity,
  }) = _DashboardReport;
}

/// One audit event in the dashboard's recent activity (`ActivityRow`).
@freezed
abstract class ReportActivity with _$ReportActivity {
  const factory ReportActivity({
    required DateTime atUtc,
    required String action,
    required String entityType,
    required String entityId,
    String? actorUserId,
    String? reason,
  }) = _ReportActivity;
}
