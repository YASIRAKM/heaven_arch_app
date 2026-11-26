import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_directory_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_read_providers.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendors_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'archive_vendor_controller.g.dart';

/// Archives a vendor. `AsyncData(false)` is idle, `AsyncData(true)` is done,
/// `AsyncError(Failure)` failed.
@riverpod
class ArchiveVendorController extends _$ArchiveVendorController {
  @override
  AsyncValue<bool> build() => const AsyncData(false);

  void reset() => state = const AsyncData(false);

  Future<void> archive(String vendorId) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref.read(archiveVendorProvider).call(vendorId);
    if (!ref.mounted) return;
    switch (result) {
      case Left(value: final failure):
        state = AsyncError(failure, StackTrace.current);
      case Right():
        ref
          ..invalidate(vendorDirectoryProvider)
          ..invalidate(vendorDetailProvider(vendorId));
        state = const AsyncData(true);
    }
  }
}
