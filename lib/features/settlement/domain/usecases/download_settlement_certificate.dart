import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_certificate_repository.dart';

/// Input for [DownloadSettlementCertificate].
@immutable
final class DownloadSettlementCertificateParams {
  const DownloadSettlementCertificateParams({
    required this.settlementId,
    this.settlementNumber,
  });

  final String settlementId;

  /// Such as `ST-2026-0004`; names the file when the server sends no name.
  final String? settlementNumber;

  @override
  bool operator ==(Object other) =>
      other is DownloadSettlementCertificateParams &&
      other.settlementId == settlementId &&
      other.settlementNumber == settlementNumber;

  @override
  int get hashCode => Object.hash(settlementId, settlementNumber);
}

/// `GET /settlements/{settlementId}/pdf` (Owner, Admin): saves the closing
/// certificate. The server returns the certificate stored on finalize, or
/// re-renders it from the locked snapshot, and answers `INVALID_STATE` for
/// a settlement that is not finalized (`SettlementService.CertificateAsync`).
final class DownloadSettlementCertificate
    implements UseCase<Uri?, DownloadSettlementCertificateParams> {
  const DownloadSettlementCertificate(this._repository);

  final SettlementCertificateRepository _repository;

  /// The server names the file `{SettlementNumber}.pdf`; the same name is
  /// the fallback when the response carries no `Content-Disposition`.
  static String fallbackFileName(String? settlementNumber) {
    final number = settlementNumber?.trim();
    return number == null || number.isEmpty
        ? 'settlement-certificate.pdf'
        : '$number.pdf';
  }

  @override
  FutureEither<Uri?> call(DownloadSettlementCertificateParams params) =>
      _repository.saveCertificate(
        settlementId: params.settlementId,
        fallbackFileName: fallbackFileName(params.settlementNumber),
      );
}
