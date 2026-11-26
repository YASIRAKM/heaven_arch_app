// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_vendor_payment_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Records a vendor payment (money write). `AsyncData(null)` is idle,
/// loading is in flight, `AsyncData(payment)` is the server's record and
/// `AsyncError(Failure)` failed.
///
/// Nothing on screen changes until the server confirms. Then the ledger
/// revision is bumped, so the vendor, its statement and payments, the
/// directory and other modules' cashbook and report screens reload.

@ProviderFor(RecordVendorPaymentController)
final recordVendorPaymentControllerProvider =
    RecordVendorPaymentControllerProvider._();

/// Records a vendor payment (money write). `AsyncData(null)` is idle,
/// loading is in flight, `AsyncData(payment)` is the server's record and
/// `AsyncError(Failure)` failed.
///
/// Nothing on screen changes until the server confirms. Then the ledger
/// revision is bumped, so the vendor, its statement and payments, the
/// directory and other modules' cashbook and report screens reload.
final class RecordVendorPaymentControllerProvider
    extends
        $NotifierProvider<
          RecordVendorPaymentController,
          AsyncValue<VendorPayment?>
        > {
  /// Records a vendor payment (money write). `AsyncData(null)` is idle,
  /// loading is in flight, `AsyncData(payment)` is the server's record and
  /// `AsyncError(Failure)` failed.
  ///
  /// Nothing on screen changes until the server confirms. Then the ledger
  /// revision is bumped, so the vendor, its statement and payments, the
  /// directory and other modules' cashbook and report screens reload.
  RecordVendorPaymentControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordVendorPaymentControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordVendorPaymentControllerHash();

  @$internal
  @override
  RecordVendorPaymentController create() => RecordVendorPaymentController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<VendorPayment?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<VendorPayment?>>(value),
    );
  }
}

String _$recordVendorPaymentControllerHash() =>
    r'ea568dd174ccf58dd479e34e51362de221418ee7';

/// Records a vendor payment (money write). `AsyncData(null)` is idle,
/// loading is in flight, `AsyncData(payment)` is the server's record and
/// `AsyncError(Failure)` failed.
///
/// Nothing on screen changes until the server confirms. Then the ledger
/// revision is bumped, so the vendor, its statement and payments, the
/// directory and other modules' cashbook and report screens reload.

abstract class _$RecordVendorPaymentController
    extends $Notifier<AsyncValue<VendorPayment?>> {
  AsyncValue<VendorPayment?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<VendorPayment?>, AsyncValue<VendorPayment?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<VendorPayment?>,
                AsyncValue<VendorPayment?>
              >,
              AsyncValue<VendorPayment?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
