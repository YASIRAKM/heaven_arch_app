import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_file_repository.dart';

/// Downloads a run's PDF (`GET /payroll/runs/{runId}/pdf`) and saves it on
/// the device. Read only: nothing about the run changes, and there is no
/// status precondition (`PayrollService.RunPdfAsync`).
final class DownloadPayrollRunPdf
    implements UseCase<Uri?, DownloadPayrollRunPdfParams> {
  const DownloadPayrollRunPdf(this._repository);

  final PayrollRunFileRepository _repository;

  @override
  FutureEither<Uri?> call(DownloadPayrollRunPdfParams params) => _repository
      .saveRunPdf(params.runId, fallbackFileName: params.fallbackFileName);
}

/// Which run to download. The week is only used for the fallback file name.
@immutable
final class DownloadPayrollRunPdfParams {
  const DownloadPayrollRunPdfParams({
    required this.runId,
    required this.weekStart,
    required this.weekEnd,
  });

  final String runId;
  final DateTime weekStart;
  final DateTime weekEnd;

  /// The server's own name, `payroll_{yyyyMMdd}_{yyyyMMdd}.pdf`
  /// (`PayrollService.RunPdfAsync`), used only when the response carries
  /// no `Content-Disposition`.
  String get fallbackFileName =>
      'payroll_${_compactDate(weekStart)}_${_compactDate(weekEnd)}.pdf';

  static String _compactDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}'
      '${date.month.toString().padLeft(2, '0')}'
      '${date.day.toString().padLeft(2, '0')}';

  @override
  bool operator ==(Object other) =>
      other is DownloadPayrollRunPdfParams &&
      other.runId == runId &&
      other.weekStart == weekStart &&
      other.weekEnd == weekEnd;

  @override
  int get hashCode => Object.hash(runId, weekStart, weekEnd);
}
