// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_run_pdf_download_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Downloads a run's PDF (`GET /payroll/runs/{runId}/pdf`) and saves it.
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), saved
/// (`AsyncData(uri)`; null when cancelled or taken by the browser) or failed
/// (`AsyncError(Failure)`). Read only, so nothing is invalidated.

@ProviderFor(PayrollRunPdfDownloadController)
final payrollRunPdfDownloadControllerProvider =
    PayrollRunPdfDownloadControllerProvider._();

/// Downloads a run's PDF (`GET /payroll/runs/{runId}/pdf`) and saves it.
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), saved
/// (`AsyncData(uri)`; null when cancelled or taken by the browser) or failed
/// (`AsyncError(Failure)`). Read only, so nothing is invalidated.
final class PayrollRunPdfDownloadControllerProvider
    extends
        $NotifierProvider<PayrollRunPdfDownloadController, AsyncValue<Uri?>> {
  /// Downloads a run's PDF (`GET /payroll/runs/{runId}/pdf`) and saves it.
  ///
  /// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), saved
  /// (`AsyncData(uri)`; null when cancelled or taken by the browser) or failed
  /// (`AsyncError(Failure)`). Read only, so nothing is invalidated.
  PayrollRunPdfDownloadControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'payrollRunPdfDownloadControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payrollRunPdfDownloadControllerHash();

  @$internal
  @override
  PayrollRunPdfDownloadController create() => PayrollRunPdfDownloadController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Uri?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Uri?>>(value),
    );
  }
}

String _$payrollRunPdfDownloadControllerHash() =>
    r'1ebfbd98dbbe40701c61c263e375c8b34507be2e';

/// Downloads a run's PDF (`GET /payroll/runs/{runId}/pdf`) and saves it.
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), saved
/// (`AsyncData(uri)`; null when cancelled or taken by the browser) or failed
/// (`AsyncError(Failure)`). Read only, so nothing is invalidated.

abstract class _$PayrollRunPdfDownloadController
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
