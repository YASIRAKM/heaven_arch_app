import 'package:heavens_architecture/core/utils/typedefs.dart';

/// The closing certificate of a finalized settlement
/// (`GET /settlements/{settlementId}/pdf`, Owner and Administrator). Kept
/// apart from `SettlementRepository` because only the detail screen's
/// download needs it (Interface Segregation).
// ignore: one_member_abstracts, a seam so the download can be faked in tests.
abstract interface class SettlementCertificateRepository {
  /// Fetches the certificate PDF as the signed-in user and saves it on the
  /// device. The server's file name is used when it sends one, else
  /// [fallbackFileName].
  ///
  /// `Right(null)` means the save dialog was cancelled, or (on web) the
  /// browser took the download without reporting a path. The server answers
  /// `INVALID_STATE` for a settlement that is not finalized.
  FutureEither<Uri?> saveCertificate({
    required String settlementId,
    required String fallbackFileName,
  });
}
