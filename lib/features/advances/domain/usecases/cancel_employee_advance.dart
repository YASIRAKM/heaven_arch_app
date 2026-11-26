import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';

/// Input for [CancelEmployeeAdvance]. The reason is required and audited.
@immutable
final class CancelEmployeeAdvanceParams {
  const CancelEmployeeAdvanceParams({
    required this.employeeId,
    required this.advanceId,
    required this.reason,
  });

  final String employeeId;
  final String advanceId;
  final String reason;

  @override
  bool operator ==(Object other) =>
      other is CancelEmployeeAdvanceParams &&
      other.employeeId == employeeId &&
      other.advanceId == advanceId &&
      other.reason == reason;

  @override
  int get hashCode => Object.hash(employeeId, advanceId, reason);
}

/// `POST /employees/{employeeId}/advances/{advanceId}/cancel` (Owner,
/// Admin). Reverses the cash outflow. Only an open advance not yet recovered
/// by payroll can be cancelled (`INVALID_STATE` otherwise).
final class CancelEmployeeAdvance
    implements UseCase<EmployeeAdvance, CancelEmployeeAdvanceParams> {
  const CancelEmployeeAdvance(this._repository);

  final EmployeeAdvancesRepository _repository;

  @override
  FutureEither<EmployeeAdvance> call(CancelEmployeeAdvanceParams params) =>
      _repository.cancelEmployeeAdvance(
        employeeId: params.employeeId,
        advanceId: params.advanceId,
        reason: params.reason,
      );
}
