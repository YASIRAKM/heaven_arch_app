// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_deduction_actions_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Deduction writes: create, update, delete. Same state shape as
/// `PayrollRunActionsController`.

@ProviderFor(PayrollDeductionActionsController)
final payrollDeductionActionsControllerProvider =
    PayrollDeductionActionsControllerProvider._();

/// Deduction writes: create, update, delete. Same state shape as
/// `PayrollRunActionsController`.
final class PayrollDeductionActionsControllerProvider
    extends
        $NotifierProvider<
          PayrollDeductionActionsController,
          AsyncValue<PayrollActionResult?>
        > {
  /// Deduction writes: create, update, delete. Same state shape as
  /// `PayrollRunActionsController`.
  PayrollDeductionActionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'payrollDeductionActionsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$payrollDeductionActionsControllerHash();

  @$internal
  @override
  PayrollDeductionActionsController create() =>
      PayrollDeductionActionsController();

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

String _$payrollDeductionActionsControllerHash() =>
    r'40da15e053cc2d768667f2c51bf866cd9d1ee722';

/// Deduction writes: create, update, delete. Same state shape as
/// `PayrollRunActionsController`.

abstract class _$PayrollDeductionActionsController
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
