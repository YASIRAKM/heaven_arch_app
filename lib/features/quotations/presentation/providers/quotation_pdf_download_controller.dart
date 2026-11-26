import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/download_quotation_pdf.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotations_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quotation_pdf_download_controller.g.dart';

/// Downloads a quotation version's PDF (`GET /quotations/{id}/pdf`) and
/// saves it.
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), saved
/// (`AsyncData(uri)`; null when cancelled or taken by the browser) or failed
/// (`AsyncError(Failure)`). Read only, so nothing is invalidated.
@riverpod
class QuotationPdfDownloadController extends _$QuotationPdfDownloadController {
  @override
  AsyncValue<Uri?> build() => const AsyncData(null);

  /// Returns the outcome for the page to report, or null when a download
  /// is already in flight and this request was ignored.
  Future<Either<Failure, Uri?>?> download(
    DownloadQuotationPdfParams params,
  ) async {
    if (state.isLoading) return null;
    state = const AsyncLoading();
    final result = await ref.read(downloadQuotationPdfProvider).call(params);
    if (ref.mounted) {
      state = result.fold(
        (failure) => AsyncError(failure, StackTrace.current),
        AsyncData.new,
      );
    }
    return result;
  }
}
