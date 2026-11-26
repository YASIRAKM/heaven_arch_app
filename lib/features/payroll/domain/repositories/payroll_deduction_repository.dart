import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';

/// Reasoned payroll deductions (`/payroll/deductions`).
abstract interface class PayrollDeductionRepository {
  FutureEither<Paged<PayrollDeduction>> listDeductions(
    ListPayrollDeductionsParams params,
  );

  FutureEither<PayrollDeduction> createDeduction(PayrollDeductionInput input);

  FutureEither<PayrollDeduction> updateDeduction(
    UpdatePayrollDeductionParams params,
  );

  FutureEither<Unit> deleteDeduction(String deductionId);
}
