import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'labor_allocation.freezed.dart';

/// The share of a payment's labour cost debited to one project when the
/// payment is paid (`LaborAllocationDto`). [projectId] is null for work not
/// allocated to a project.
@freezed
abstract class LaborAllocation with _$LaborAllocation {
  const factory LaborAllocation({
    required Decimal units,
    required Decimal overtimeHours,
    required Decimal overtimeShifts,
    required Decimal amount,
    String? projectId,
  }) = _LaborAllocation;
}
