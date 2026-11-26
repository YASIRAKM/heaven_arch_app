import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/labor_allocation.dart';

part 'labor_allocation_model.freezed.dart';
part 'labor_allocation_model.g.dart';

/// Wire shape of `LaborAllocationDto`.
@freezed
abstract class LaborAllocationModel with _$LaborAllocationModel {
  const factory LaborAllocationModel({
    @DecimalConverter() required Decimal units,
    @DecimalConverter() required Decimal overtimeHours,
    @DecimalConverter() required Decimal overtimeShifts,
    @DecimalConverter() required Decimal amount,
    String? projectId,
  }) = _LaborAllocationModel;

  const LaborAllocationModel._();

  factory LaborAllocationModel.fromJson(Json json) =>
      _$LaborAllocationModelFromJson(json);

  LaborAllocation toEntity() => LaborAllocation(
    projectId: projectId,
    units: units,
    overtimeHours: overtimeHours,
    overtimeShifts: overtimeShifts,
    amount: amount,
  );
}
