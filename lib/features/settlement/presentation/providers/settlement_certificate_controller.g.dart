// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_certificate_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Saves a finalized settlement's closing certificate. Idle and done are
/// data (the saved location, or null when the dialog was cancelled or the
/// browser took the download); in flight is loading; failure is the
/// `Failure`. A read: nothing is invalidated afterwards.

@ProviderFor(SettlementCertificateController)
final settlementCertificateControllerProvider =
    SettlementCertificateControllerProvider._();

/// Saves a finalized settlement's closing certificate. Idle and done are
/// data (the saved location, or null when the dialog was cancelled or the
/// browser took the download); in flight is loading; failure is the
/// `Failure`. A read: nothing is invalidated afterwards.
final class SettlementCertificateControllerProvider
    extends
        $NotifierProvider<SettlementCertificateController, AsyncValue<Uri?>> {
  /// Saves a finalized settlement's closing certificate. Idle and done are
  /// data (the saved location, or null when the dialog was cancelled or the
  /// browser took the download); in flight is loading; failure is the
  /// `Failure`. A read: nothing is invalidated afterwards.
  SettlementCertificateControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settlementCertificateControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settlementCertificateControllerHash();

  @$internal
  @override
  SettlementCertificateController create() => SettlementCertificateController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Uri?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Uri?>>(value),
    );
  }
}

String _$settlementCertificateControllerHash() =>
    r'7416b3644c7169cfe0df6fd90f64893be1c9bb4a';

/// Saves a finalized settlement's closing certificate. Idle and done are
/// data (the saved location, or null when the dialog was cancelled or the
/// browser took the download); in flight is loading; failure is the
/// `Failure`. A read: nothing is invalidated afterwards.

abstract class _$SettlementCertificateController
    extends $Notifier<AsyncValue<Uri?>> {
  AsyncValue<Uri?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Uri?>, AsyncValue<Uri?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Uri?>, AsyncValue<Uri?>>,
              AsyncValue<Uri?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
