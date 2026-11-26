import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_repository.dart';

/// Approves a draft run (`POST /payroll/runs/{runId}/approve`, idempotent).
/// Approval is not a payment.
final class ApprovePayrollRun
    implements UseCase<PayrollRunDetail, ApprovePayrollRunParams> {
  const ApprovePayrollRun(this._repository);

  final PayrollRunRepository _repository;

  @override
  FutureEither<PayrollRunDetail> call(ApprovePayrollRunParams params) =>
      _repository.approve(params);
}
