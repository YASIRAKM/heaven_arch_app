import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_deduction_repository.dart';

/// Records a deduction (`POST /payroll/deductions`).
final class CreatePayrollDeduction
    implements UseCase<PayrollDeduction, PayrollDeductionInput> {
  const CreatePayrollDeduction(this._repository);

  final PayrollDeductionRepository _repository;

  @override
  FutureEither<PayrollDeduction> call(PayrollDeductionInput params) =>
      _repository.createDeduction(params);
}
