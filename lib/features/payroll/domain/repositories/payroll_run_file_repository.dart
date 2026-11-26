import 'package:heavens_architecture/core/utils/typedefs.dart';

/// Saves a payroll run's PDF (`GET /payroll/runs/{runId}/pdf`, Owner/Admin)
/// to the device. Kept apart from `PayrollRunRepository` because only the
/// download flow needs it (Interface Segregation).
// ignore: one_member_abstracts, a seam so the download can be mocked.
abstract interface class PayrollRunFileRepository {
  /// Downloads the run PDF as the signed-in user and saves it. The server's
  /// file name is used when it sends one, else [fallbackFileName].
  ///
  /// `Right(uri)` is where it was saved. `Right(null)` means the user
  /// cancelled the save dialog, or (on web) the browser took the download
  /// without reporting a path.
  FutureEither<Uri?> saveRunPdf(
    String runId, {
    required String fallbackFileName,
  });
}
