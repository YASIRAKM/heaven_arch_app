// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_run_pdf_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Creates a run's PDF (`POST /exports`, `reportType: PayrollRun`).
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), answered
/// (`AsyncData(pdf)`, which may be a job the server reports as failed) or
/// failed (`AsyncError(Failure)`). Nothing about the run changes, so no
/// payroll screen is invalidated.

@ProviderFor(PayrollRunPdfController)
final payrollRunPdfControllerProvider = PayrollRunPdfControllerProvider._();

/// Creates a run's PDF (`POST /exports`, `reportType: PayrollRun`).
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), answered
/// (`AsyncData(pdf)`, which may be a job the server reports as failed) or
/// failed (`AsyncError(Failure)`). Nothing about the run changes, so no
/// payroll screen is invalidated.
final class PayrollRunPdfControllerProvider
    extends
        $NotifierProvider<PayrollRunPdfController, AsyncValue<PayrollRunPdf?>> {
  /// Creates a run's PDF (`POST /exports`, `reportType: PayrollRun`).
  ///
  /// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), answered
  /// (`AsyncData(pdf)`, which may be a job the server reports as failed) or
  /// failed (`AsyncError(Failure)`). Nothing about the run changes, so no
  /// payroll screen is invalidated.
  PayrollRunPdfControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'payrollRunPdfControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payrollRunPdfControllerHash();

  @$internal
  @override
  PayrollRunPdfController create() => PayrollRunPdfController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<PayrollRunPdf?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<PayrollRunPdf?>>(value),
    );
  }
}

String _$payrollRunPdfControllerHash() =>
    r'4ce0be1a7a7d1234e51d7d7619acc4890b83ada8';

/// Creates a run's PDF (`POST /exports`, `reportType: PayrollRun`).
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), answered
/// (`AsyncData(pdf)`, which may be a job the server reports as failed) or
/// failed (`AsyncError(Failure)`). Nothing about the run changes, so no
/// payroll screen is invalidated.

abstract class _$PayrollRunPdfController
    extends $Notifier<AsyncValue<PayrollRunPdf?>> {
  AsyncValue<PayrollRunPdf?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<PayrollRunPdf?>, AsyncValue<PayrollRunPdf?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PayrollRunPdf?>,
                AsyncValue<PayrollRunPdf?>
              >,
              AsyncValue<PayrollRunPdf?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
