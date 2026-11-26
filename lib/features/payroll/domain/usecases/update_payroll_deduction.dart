import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_deduction_repository.dart';

/// Edits a deduction not yet applied to a payment
/// (`PUT /payroll/deductions/{deductionId}`).
final class UpdatePayrollDeduction
    implements UseCase<PayrollDeduction, UpdatePayrollDeductionParams> {
  const UpdatePayrollDeduction(this._repository);

  final PayrollDeductionRepository _repository;

  @override
  FutureEither<PayrollDeduction> call(UpdatePayrollDeductionParams params) =>
      _repository.updateDeduction(params);
}
