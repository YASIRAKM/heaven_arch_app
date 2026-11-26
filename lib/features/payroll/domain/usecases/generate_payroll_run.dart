import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_repository.dart';

/// Generates the draft run for a week, or adds missing employees to an
/// existing draft (`POST /payroll/weeks/generate`, idempotent).
final class GeneratePayrollRun
    implements UseCase<PayrollRunDetail, GeneratePayrollParams> {
  const GeneratePayrollRun(this._repository);

  final PayrollRunRepository _repository;

  @override
  FutureEither<PayrollRunDetail> call(GeneratePayrollParams params) =>
      _repository.generate(params);
}
