import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/record_vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_read_providers.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendors_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'record_vendor_payment_controller.g.dart';

/// Records a vendor payment (money write). `AsyncData(null)` is idle,
/// loading is in flight, `AsyncData(payment)` is the server's record and
/// `AsyncError(Failure)` failed.
///
/// Nothing on screen changes until the server confirms. Then the ledger
/// revision is bumped, so the vendor, its statement and payments, the
/// directory and other modules' cashbook and report screens reload.
@riverpod
class RecordVendorPaymentController extends _$RecordVendorPaymentController {
  @override
  AsyncValue<VendorPayment?> build() => const AsyncData(null);

  /// Clears a previous result before a new dialog opens.
  void reset() => state = const AsyncData(null);

  /// [key] comes from the form, one per intent, so retrying the same submit
  /// replays on the server instead of paying twice.
  Future<void> record({
    required String vendorId,
    required VendorPaymentDraft draft,
    required IdempotencyKey key,
  }) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref
        .read(recordVendorPaymentProvider)
        .call(
          RecordVendorPaymentParams(vendorId: vendorId, draft: draft, key: key),
        );
    if (!ref.mounted) return;
    switch (result) {
      case Left(value: final failure):
        state = AsyncError(failure, StackTrace.current);
      case Right(value: final payment):
        ref
          ..invalidate(vendorPaymentsProvider(vendorId))
          ..invalidate(vendorDetailProvider(vendorId))
          ..read(ledgerRevisionProvider.notifier).bump();
        state = AsyncData(payment);
    }
  }
}
