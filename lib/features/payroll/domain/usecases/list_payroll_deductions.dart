import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_deduction_repository.dart';

/// Lists payroll deductions (`GET /payroll/deductions`).
final class ListPayrollDeductions
    implements UseCase<Paged<PayrollDeduction>, ListPayrollDeductionsParams> {
  const ListPayrollDeductions(this._repository);

  final PayrollDeductionRepository _repository;

  @override
  FutureEither<Paged<PayrollDeduction>> call(
    ListPayrollDeductionsParams params,
  ) => _repository.listDeductions(params);
}
