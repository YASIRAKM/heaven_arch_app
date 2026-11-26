import 'package:heavens_architecture/core/files/file_downloader.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_certificate_repository.dart';

/// [SettlementCertificateRepository] over the shared [FileDownloader]
/// (F14): `ApiClient.getBytes` with the bearer token, then the device's
/// save dialog or browser download. The downloader already maps every
/// error to a `Failure` through `guard()`.
final class SettlementCertificateRepositoryImpl
    implements SettlementCertificateRepository {
  const SettlementCertificateRepositoryImpl(this._downloader);

  final FileDownloader _downloader;

  /// `SettlementsController.cs`: `GET api/v1/settlements/{id}/pdf`.
  static String certificatePath(String settlementId) =>
      'settlements/${Uri.encodeComponent(settlementId)}/pdf';

  @override
  FutureEither<Uri?> saveCertificate({
    required String settlementId,
    required String fallbackFileName,
  }) => _downloader.downloadAndSave(
    certificatePath(settlementId),
    fallbackFileName: fallbackFileName,
  );
}
