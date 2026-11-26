import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_repository.dart';

/// Reads one run with its payment lines (`GET /payroll/runs/{runId}`). Params: the run id.
final class GetPayrollRun implements UseCase<PayrollRunDetail, String> {
  const GetPayrollRun(this._repository);

  final PayrollRunRepository _repository;

  @override
  FutureEither<PayrollRunDetail> call(String params) =>
      _repository.getRun(params);
}
