import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';

part 'profit_loss_report.freezed.dart';

/// Profit and loss for the business or one project (`ProfitLossDto`).
@freezed
abstract class ProfitLossReport with _$ProfitLossReport {
  const factory ProfitLossReport({
    required ReportMeta meta,

    /// The server's statement of what counts as revenue and expense.
    required String basis,
    required List<AmountLine> revenue,
    required List<AmountLine> expenses,
    required Decimal totalRevenue,
    required Decimal totalExpenses,
    required Decimal profitLoss,

    /// Cash movements kept out of profit and loss, listed for clarity.
    required List<AmountLine> excludedFromProfitLoss,
  }) = _ProfitLossReport;
}

/// A labelled amount (`AmountLine`). The label is server text.
@freezed
abstract class AmountLine with _$AmountLine {
  const factory AmountLine({required String label, required Decimal amount}) =
      _AmountLine;
}
