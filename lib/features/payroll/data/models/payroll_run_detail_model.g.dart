// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_run_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PayrollRunDetailModel _$PayrollRunDetailModelFromJson(
  Map<String, dynamic> json,
) => _PayrollRunDetailModel(
  run: PayrollRunModel.fromJson(json['run'] as Map<String, dynamic>),
  payments: (json['payments'] as List<dynamic>)
      .map((e) => PayrollPaymentModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PayrollRunDetailModelToJson(
  _PayrollRunDetailModel instance,
) => <String, dynamic>{
  'run': instance.run.toJson(),
  'payments': instance.payments.map((e) => e.toJson()).toList(),
};
