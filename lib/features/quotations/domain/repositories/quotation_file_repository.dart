import 'package:heavens_architecture/core/utils/typedefs.dart';

/// Saves a quotation version's PDF (`GET /quotations/{quotationId}/pdf`, any
/// member with access to the project) to the device. Kept apart from
/// `QuotationsRepository` because only the download flow needs it
/// (Interface Segregation).
// ignore: one_member_abstracts, a seam so the download can be mocked.
abstract interface class QuotationFileRepository {
  /// Downloads the PDF as the signed-in user and saves it. The server's file
  /// name is used when it sends one, else [fallbackFileName].
  ///
  /// `Right(uri)` is where it was saved. `Right(null)` means the user
  /// cancelled the save dialog, or (on web) the browser took the download
  /// without reporting a path.
  FutureEither<Uri?> saveQuotationPdf(
    String quotationId, {
    required String fallbackFileName,
  });
}
