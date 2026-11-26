import 'package:heavens_architecture/core/files/file_downloader.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_file_repository.dart';

/// [PayrollRunFileRepository] over the shared [FileDownloader] (F14), which
/// fetches the bytes through `ApiClient.getBytes` (bearer token and refresh
/// from the auth interceptor) and saves them, already wrapped in `guard()`.
final class PayrollRunFileRepositoryImpl implements PayrollRunFileRepository {
  const PayrollRunFileRepositoryImpl(this._downloader);

  final FileDownloader _downloader;

  @override
  FutureEither<Uri?> saveRunPdf(
    String runId, {
    required String fallbackFileName,
  }) => _downloader.downloadAndSave(
    'payroll/runs/${Uri.encodeComponent(runId)}/pdf',
    fallbackFileName: fallbackFileName,
  );
}
