import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_deduction_repository.dart';

/// Deletes a deduction not yet applied to a payment
/// (`DELETE /payroll/deductions/{deductionId}`). Params: the deduction id.
final class DeletePayrollDeduction implements UseCase<Unit, String> {
  const DeletePayrollDeduction(this._repository);

  final PayrollDeductionRepository _repository;

  @override
  FutureEither<Unit> call(String params) => _repository.deleteDeduction(params);
}
