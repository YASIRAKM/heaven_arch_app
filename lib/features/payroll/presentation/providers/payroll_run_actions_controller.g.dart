// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_run_actions_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Run and payment writes: generate, approve, mark paid, cancel.
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), confirmed
/// (`AsyncData(result)`) or failed (`AsyncError(Failure)`). Success is set
/// only after the server confirms; nothing is updated optimistically.

@ProviderFor(PayrollRunActionsController)
final payrollRunActionsControllerProvider =
    PayrollRunActionsControllerProvider._();

/// Run and payment writes: generate, approve, mark paid, cancel.
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), confirmed
/// (`AsyncData(result)`) or failed (`AsyncError(Failure)`). Success is set
/// only after the server confirms; nothing is updated optimistically.
final class PayrollRunActionsControllerProvider
    extends
        $NotifierProvider<
          PayrollRunActionsController,
          AsyncValue<PayrollActionResult?>
        > {
  /// Run and payment writes: generate, approve, mark paid, cancel.
  ///
  /// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), confirmed
  /// (`AsyncData(result)`) or failed (`AsyncError(Failure)`). Success is set
  /// only after the server confirms; nothing is updated optimistically.
  PayrollRunActionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'payrollRunActionsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payrollRunActionsControllerHash();

  @$internal
  @override
  PayrollRunActionsController create() => PayrollRunActionsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<PayrollActionResult?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<PayrollActionResult?>>(
        value,
      ),
    );
  }
}

String _$payrollRunActionsControllerHash() =>
    r'1d7aeb8017775c3d862b0a4feae6457df45f4764';

/// Run and payment writes: generate, approve, mark paid, cancel.
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), confirmed
/// (`AsyncData(result)`) or failed (`AsyncError(Failure)`). Success is set
/// only after the server confirms; nothing is updated optimistically.

abstract class _$PayrollRunActionsController
    extends $Notifier<AsyncValue<PayrollActionResult?>> {
  AsyncValue<PayrollActionResult?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PayrollActionResult?>,
              AsyncValue<PayrollActionResult?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PayrollActionResult?>,
                AsyncValue<PayrollActionResult?>
              >,
              AsyncValue<PayrollActionResult?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
