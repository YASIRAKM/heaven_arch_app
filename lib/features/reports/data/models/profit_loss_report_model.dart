import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/reports/data/models/report_meta_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/profit_loss_report.dart';

part 'profit_loss_report_model.freezed.dart';
part 'profit_loss_report_model.g.dart';

/// Wire form of `ProfitLossDto`.
@freezed
abstract class ProfitLossReportModel with _$ProfitLossReportModel {
  const factory ProfitLossReportModel({
    required ReportMetaModel meta,
    required String basis,
    required List<AmountLineModel> revenue,
    required List<AmountLineModel> expenses,
    @DecimalConverter() required Decimal totalRevenue,
    @DecimalConverter() required Decimal totalExpenses,
    @DecimalConverter() required Decimal profitLoss,
    required List<AmountLineModel> excludedFromProfitLoss,
  }) = _ProfitLossReportModel;

  const ProfitLossReportModel._();

  factory ProfitLossReportModel.fromJson(Map<String, dynamic> json) =>
      _$ProfitLossReportModelFromJson(json);

  ProfitLossReport toEntity() => ProfitLossReport(
    meta: meta.toEntity(),
    basis: basis,
    revenue: [for (final line in revenue) line.toEntity()],
    expenses: [for (final line in expenses) line.toEntity()],
    totalRevenue: totalRevenue,
    totalExpenses: totalExpenses,
    profitLoss: profitLoss,
    excludedFromProfitLoss: [
      for (final line in excludedFromProfitLoss) line.toEntity(),
    ],
  );
}

/// Wire form of `AmountLine`.
@freezed
abstract class AmountLineModel with _$AmountLineModel {
  const factory AmountLineModel({
    required String label,
    @DecimalConverter() required Decimal amount,
  }) = _AmountLineModel;

  const AmountLineModel._();

  factory AmountLineModel.fromJson(Map<String, dynamic> json) =>
      _$AmountLineModelFromJson(json);

  AmountLine toEntity() => AmountLine(label: label, amount: amount);
}
