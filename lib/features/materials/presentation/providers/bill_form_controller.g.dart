// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Creates a draft bill, or saves an edit of a draft or reviewed bill.
/// Neither endpoint is idempotent, so a failure is never retried
/// automatically; the form keeps the input and the user submits again.

@ProviderFor(BillFormController)
final billFormControllerProvider = BillFormControllerProvider._();

/// Creates a draft bill, or saves an edit of a draft or reviewed bill.
/// Neither endpoint is idempotent, so a failure is never retried
/// automatically; the form keeps the input and the user submits again.
final class BillFormControllerProvider
    extends $NotifierProvider<BillFormController, MutationState<MaterialBill>> {
  /// Creates a draft bill, or saves an edit of a draft or reviewed bill.
  /// Neither endpoint is idempotent, so a failure is never retried
  /// automatically; the form keeps the input and the user submits again.
  BillFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billFormControllerHash();

  @$internal
  @override
  BillFormController create() => BillFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MutationState<MaterialBill> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MutationState<MaterialBill>>(value),
    );
  }
}

String _$billFormControllerHash() =>
    r'1f801e6b999e02f8375dff36e7566a9e50a23b45';

/// Creates a draft bill, or saves an edit of a draft or reviewed bill.
/// Neither endpoint is idempotent, so a failure is never retried
/// automatically; the form keeps the input and the user submits again.

abstract class _$BillFormController
    extends $Notifier<MutationState<MaterialBill>> {
  MutationState<MaterialBill> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<MutationState<MaterialBill>, MutationState<MaterialBill>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                MutationState<MaterialBill>,
                MutationState<MaterialBill>
              >,
              MutationState<MaterialBill>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
