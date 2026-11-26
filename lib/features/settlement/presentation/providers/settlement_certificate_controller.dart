import 'package:heavens_architecture/features/settlement/domain/usecases/download_settlement_certificate.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settlement_certificate_controller.g.dart';

/// Saves a finalized settlement's closing certificate. Idle and done are
/// data (the saved location, or null when the dialog was cancelled or the
/// browser took the download); in flight is loading; failure is the
/// `Failure`. A read: nothing is invalidated afterwards.
@riverpod
class SettlementCertificateController
    extends _$SettlementCertificateController {
  @override
  AsyncValue<Uri?> build() => const AsyncData(null);

  Future<void> download({
    required String settlementId,
    String? settlementNumber,
  }) async {
    // One download at a time; a second tap while saving is ignored.
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref
        .read(downloadSettlementCertificateProvider)
        .call(
          DownloadSettlementCertificateParams(
            settlementId: settlementId,
            settlementNumber: settlementNumber,
          ),
        );
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      AsyncData.new,
    );
  }
}
