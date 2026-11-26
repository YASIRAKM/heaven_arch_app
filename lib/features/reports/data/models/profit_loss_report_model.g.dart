// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profit_loss_report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfitLossReportModel _$ProfitLossReportModelFromJson(
  Map<String, dynamic> json,
) => _ProfitLossReportModel(
  meta: ReportMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
  basis: json['basis'] as String,
  revenue: (json['revenue'] as List<dynamic>)
      .map((e) => AmountLineModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  expenses: (json['expenses'] as List<dynamic>)
      .map((e) => AmountLineModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalRevenue: const DecimalConverter().fromJson(
    json['totalRevenue'] as Object,
  ),
  totalExpenses: const DecimalConverter().fromJson(
    json['totalExpenses'] as Object,
  ),
  profitLoss: const DecimalConverter().fromJson(json['profitLoss'] as Object),
  excludedFromProfitLoss: (json['excludedFromProfitLoss'] as List<dynamic>)
      .map((e) => AmountLineModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProfitLossReportModelToJson(
  _ProfitLossReportModel instance,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'basis': instance.basis,
  'revenue': instance.revenue.map((e) => e.toJson()).toList(),
  'expenses': instance.expenses.map((e) => e.toJson()).toList(),
  'totalRevenue': const DecimalConverter().toJson(instance.totalRevenue),
  'totalExpenses': const DecimalConverter().toJson(instance.totalExpenses),
  'profitLoss': const DecimalConverter().toJson(instance.profitLoss),
  'excludedFromProfitLoss': instance.excludedFromProfitLoss
      .map((e) => e.toJson())
      .toList(),
};

_AmountLineModel _$AmountLineModelFromJson(Map<String, dynamic> json) =>
    _AmountLineModel(
      label: json['label'] as String,
      amount: const DecimalConverter().fromJson(json['amount'] as Object),
    );

Map<String, dynamic> _$AmountLineModelToJson(_AmountLineModel instance) =>
    <String, dynamic>{
      'label': instance.label,
      'amount': const DecimalConverter().toJson(instance.amount),
    };
