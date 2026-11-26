import 'package:heavens_architecture/core/files/file_downloader.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotation_file_repository.dart';

/// [QuotationFileRepository] over the shared [FileDownloader] (F14), which
/// fetches the bytes through `ApiClient.getBytes` (bearer token and refresh
/// from the auth interceptor) and saves them, already wrapped in `guard()`.
final class QuotationFileRepositoryImpl implements QuotationFileRepository {
  const QuotationFileRepositoryImpl(this._downloader);

  final FileDownloader _downloader;

  @override
  FutureEither<Uri?> saveQuotationPdf(
    String quotationId, {
    required String fallbackFileName,
  }) => _downloader.downloadAndSave(
    'quotations/${Uri.encodeComponent(quotationId)}/pdf',
    fallbackFileName: fallbackFileName,
  );
}
