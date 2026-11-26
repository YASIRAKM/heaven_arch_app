import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_repository.dart';

/// Creates the run's PDF (wage slips) through `POST /exports` with
/// `reportType: PayrollRun`. `ExportService` renders it with
/// `PayrollService.RunPdfAsync`, the same document as
/// `GET /payroll/runs/{runId}/pdf`. Nothing about the run changes.
final class ExportPayrollRunPdf
    implements UseCase<PayrollRunPdf, ExportPayrollRunPdfParams> {
  const ExportPayrollRunPdf(this._repository);

  final PayrollRunRepository _repository;

  @override
  FutureEither<PayrollRunPdf> call(ExportPayrollRunPdfParams params) =>
      _repository.exportRunPdf(params);
}
