import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_repository.dart';

/// Lists payroll runs overlapping a date range (`GET /payroll/weeks`).
final class ListPayrollRuns
    implements UseCase<Paged<PayrollRun>, ListPayrollRunsParams> {
  const ListPayrollRuns(this._repository);

  final PayrollRunRepository _repository;

  @override
  FutureEither<Paged<PayrollRun>> call(ListPayrollRunsParams params) =>
      _repository.listRuns(params);
}
