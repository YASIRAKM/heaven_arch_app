import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/update_vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/vendor_rules.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_directory_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_read_providers.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendors_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'vendor_editor_controller.g.dart';

/// Add and edit vendor. `AsyncData(null)` is idle, loading is in flight,
/// `AsyncData(vendor)` is the saved record, `AsyncError(Failure)` failed.
///
/// When the server posted an opening entry (a non-zero opening balance on
/// create, or a corrected balance or date on edit), the ledger revision is
/// bumped so statements and reports reload.
@riverpod
class VendorEditorController extends _$VendorEditorController {
  @override
  AsyncValue<Vendor?> build() => const AsyncData(null);

  /// Clears a previous result before a new dialog opens.
  void reset() => state = const AsyncData(null);

  Future<void> create(VendorDraft draft) =>
      _run(() => ref.read(createVendorProvider).call(draft));

  /// [existing] is the vendor as shown when the form opened; it tells
  /// whether the saved opening balance or date differs.
  Future<void> update(Vendor existing, VendorDraft draft) => _run(
    () => ref
        .read(updateVendorProvider)
        .call(UpdateVendorParams(vendorId: existing.id, draft: draft)),
    existing: existing,
  );

  Future<void> _run(
    Future<Either<Failure, Vendor>> Function() save, {
    Vendor? existing,
  }) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await save();
    if (!ref.mounted) return;
    final vendorId = existing?.id;
    switch (result) {
      case Left(value: final failure):
        // The record changed on the server (archived meanwhile): show it fresh.
        if (failure is InvalidStateFailure && vendorId != null) {
          ref.invalidate(vendorDetailProvider(vendorId));
        }
        state = AsyncError(failure, StackTrace.current);
      case Right(value: final vendor):
        ref.invalidate(vendorDirectoryProvider);
        if (vendorId != null) ref.invalidate(vendorDetailProvider(vendorId));
        if (openingEntryPosted(after: vendor, before: existing)) {
          ref.read(ledgerRevisionProvider.notifier).bump();
        }
        state = AsyncData(vendor);
    }
  }
}
