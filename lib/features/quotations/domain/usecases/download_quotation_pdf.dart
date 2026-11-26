import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotation_file_repository.dart';

/// Downloads one quotation version's PDF (`GET /quotations/{id}/pdf`) and
/// saves it on the device. Read only: any status, no ledger effect
/// (`QuotationService.PdfAsync`).
final class DownloadQuotationPdf
    implements UseCase<Uri?, DownloadQuotationPdfParams> {
  const DownloadQuotationPdf(this._repository);

  final QuotationFileRepository _repository;

  @override
  FutureEither<Uri?> call(DownloadQuotationPdfParams params) =>
      _repository.saveQuotationPdf(
        params.quotationId,
        fallbackFileName: params.fallbackFileName,
      );
}

/// Which version to download. Number and version only name the fallback file.
@immutable
final class DownloadQuotationPdfParams {
  const DownloadQuotationPdfParams({
    required this.quotationId,
    required this.quotationNumber,
    required this.version,
  });

  final String quotationId;
  final String quotationNumber;
  final int version;

  /// The server's own name, `{QuotationNumber}-v{Version}.pdf`
  /// (`QuotationService.PdfAsync`), used only when the response carries no
  /// `Content-Disposition`.
  String get fallbackFileName => '$quotationNumber-v$version.pdf';

  @override
  bool operator ==(Object other) =>
      other is DownloadQuotationPdfParams &&
      other.quotationId == quotationId &&
      other.quotationNumber == quotationNumber &&
      other.version == version;

  @override
  int get hashCode => Object.hash(quotationId, quotationNumber, version);
}
