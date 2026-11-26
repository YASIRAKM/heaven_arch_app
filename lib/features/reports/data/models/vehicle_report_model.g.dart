// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VehicleReportModel _$VehicleReportModelFromJson(
  Map<String, dynamic> json,
) => _VehicleReportModel(
  meta: ReportMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
  rows: (json['rows'] as List<dynamic>)
      .map((e) => VehicleReportRowModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalIncome: const DecimalConverter().fromJson(json['totalIncome'] as Object),
  totalExpenses: const DecimalConverter().fromJson(
    json['totalExpenses'] as Object,
  ),
  totalMargin: const DecimalConverter().fromJson(json['totalMargin'] as Object),
);

Map<String, dynamic> _$VehicleReportModelToJson(_VehicleReportModel instance) =>
    <String, dynamic>{
      'meta': instance.meta.toJson(),
      'rows': instance.rows.map((e) => e.toJson()).toList(),
      'totalIncome': const DecimalConverter().toJson(instance.totalIncome),
      'totalExpenses': const DecimalConverter().toJson(instance.totalExpenses),
      'totalMargin': const DecimalConverter().toJson(instance.totalMargin),
    };

_VehicleReportRowModel _$VehicleReportRowModelFromJson(
  Map<String, dynamic> json,
) => _VehicleReportRowModel(
  vehicleId: json['vehicleId'] as String,
  vehicleName: json['vehicleName'] as String,
  registrationNumber: json['registrationNumber'] as String,
  income: const DecimalConverter().fromJson(json['income'] as Object),
  expenses: json['expenses'] as Map<String, dynamic>,
  totalExpenses: const DecimalConverter().fromJson(
    json['totalExpenses'] as Object,
  ),
  margin: const DecimalConverter().fromJson(json['margin'] as Object),
);

Map<String, dynamic> _$VehicleReportRowModelToJson(
  _VehicleReportRowModel instance,
) => <String, dynamic>{
  'vehicleId': instance.vehicleId,
  'vehicleName': instance.vehicleName,
  'registrationNumber': instance.registrationNumber,
  'income': const DecimalConverter().toJson(instance.income),
  'expenses': instance.expenses,
  'totalExpenses': const DecimalConverter().toJson(instance.totalExpenses),
  'margin': const DecimalConverter().toJson(instance.margin),
};
