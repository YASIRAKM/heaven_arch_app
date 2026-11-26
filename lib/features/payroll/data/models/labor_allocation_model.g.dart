// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labor_allocation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LaborAllocationModel _$LaborAllocationModelFromJson(
  Map<String, dynamic> json,
) => _LaborAllocationModel(
  units: const DecimalConverter().fromJson(json['units'] as Object),
  overtimeHours: const DecimalConverter().fromJson(
    json['overtimeHours'] as Object,
  ),
  overtimeShifts: const DecimalConverter().fromJson(
    json['overtimeShifts'] as Object,
  ),
  amount: const DecimalConverter().fromJson(json['amount'] as Object),
  projectId: json['projectId'] as String?,
);

Map<String, dynamic> _$LaborAllocationModelToJson(
  _LaborAllocationModel instance,
) => <String, dynamic>{
  'units': const DecimalConverter().toJson(instance.units),
  'overtimeHours': const DecimalConverter().toJson(instance.overtimeHours),
  'overtimeShifts': const DecimalConverter().toJson(instance.overtimeShifts),
  'amount': const DecimalConverter().toJson(instance.amount),
  'projectId': instance.projectId,
};
