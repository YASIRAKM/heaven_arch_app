import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';

/// Input for [PayEmployeeAdvance]. [key] is created once per intent.
@immutable
final class PayEmployeeAdvanceParams {
  const PayEmployeeAdvanceParams({
    required this.employeeId,
    required this.draft,
    required this.key,
  });

  final String employeeId;
  final EmployeeAdvanceDraft draft;
  final IdempotencyKey key;

  @override
  bool operator ==(Object other) =>
      other is PayEmployeeAdvanceParams &&
      other.employeeId == employeeId &&
      other.draft == draft &&
      other.key == key;

  @override
  int get hashCode => Object.hash(employeeId, draft, key);
}

/// `POST /employees/{employeeId}/advances` (Owner, Admin; idempotent). A
/// cashbook outflow, recovered from the next generated payroll. An inactive
/// employee answers `INVALID_STATE`.
final class PayEmployeeAdvance
    implements UseCase<EmployeeAdvance, PayEmployeeAdvanceParams> {
  const PayEmployeeAdvance(this._repository);

  final EmployeeAdvancesRepository _repository;

  @override
  FutureEither<EmployeeAdvance> call(PayEmployeeAdvanceParams params) =>
      _repository.payEmployeeAdvance(
        employeeId: params.employeeId,
        draft: params.draft,
        key: params.key,
      );
}
