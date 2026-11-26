// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_actions_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Writes on one bill: mark reviewed, post with the confirmed net, void,
/// record a return and attach source files. Every success bumps
/// `DataRevision(materialBills)`, which refreshes this bill, both modules'
/// lists and metrics, and (through `LedgerRevision`) the vendor, project,
/// cashbook, settlement and report reads. A failure is never retried
/// automatically; post and returns carry the dialog's idempotency key so a
/// user retry cannot write twice.

@ProviderFor(BillActionsController)
final billActionsControllerProvider = BillActionsControllerFamily._();

/// Writes on one bill: mark reviewed, post with the confirmed net, void,
/// record a return and attach source files. Every success bumps
/// `DataRevision(materialBills)`, which refreshes this bill, both modules'
/// lists and metrics, and (through `LedgerRevision`) the vendor, project,
/// cashbook, settlement and report reads. A failure is never retried
/// automatically; post and returns carry the dialog's idempotency key so a
/// user retry cannot write twice.
final class BillActionsControllerProvider
    extends
        $NotifierProvider<BillActionsController, MutationState<MaterialBill>> {
  /// Writes on one bill: mark reviewed, post with the confirmed net, void,
  /// record a return and attach source files. Every success bumps
  /// `DataRevision(materialBills)`, which refreshes this bill, both modules'
  /// lists and metrics, and (through `LedgerRevision`) the vendor, project,
  /// cashbook, settlement and report reads. A failure is never retried
  /// automatically; post and returns carry the dialog's idempotency key so a
  /// user retry cannot write twice.
  BillActionsControllerProvider._({
    required BillActionsControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'billActionsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$billActionsControllerHash();

  @override
  String toString() {
    return r'billActionsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  BillActionsController create() => BillActionsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MutationState<MaterialBill> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MutationState<MaterialBill>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is BillActionsControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$billActionsControllerHash() =>
    r'f6bb0e3003c38e009a743e67c14c43d9513a2812';

/// Writes on one bill: mark reviewed, post with the confirmed net, void,
/// record a return and attach source files. Every success bumps
/// `DataRevision(materialBills)`, which refreshes this bill, both modules'
/// lists and metrics, and (through `LedgerRevision`) the vendor, project,
/// cashbook, settlement and report reads. A failure is never retried
/// automatically; post and returns carry the dialog's idempotency key so a
/// user retry cannot write twice.

final class BillActionsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          BillActionsController,
          MutationState<MaterialBill>,
          MutationState<MaterialBill>,
          MutationState<MaterialBill>,
          String
        > {
  BillActionsControllerFamily._()
    : super(
        retry: null,
        name: r'billActionsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Writes on one bill: mark reviewed, post with the confirmed net, void,
  /// record a return and attach source files. Every success bumps
  /// `DataRevision(materialBills)`, which refreshes this bill, both modules'
  /// lists and metrics, and (through `LedgerRevision`) the vendor, project,
  /// cashbook, settlement and report reads. A failure is never retried
  /// automatically; post and returns carry the dialog's idempotency key so a
  /// user retry cannot write twice.

  BillActionsControllerProvider call(String billId) =>
      BillActionsControllerProvider._(argument: billId, from: this);

  @override
  String toString() => r'billActionsControllerProvider';
}

/// Writes on one bill: mark reviewed, post with the confirmed net, void,
/// record a return and attach source files. Every success bumps
/// `DataRevision(materialBills)`, which refreshes this bill, both modules'
/// lists and metrics, and (through `LedgerRevision`) the vendor, project,
/// cashbook, settlement and report reads. A failure is never retried
/// automatically; post and returns carry the dialog's idempotency key so a
/// user retry cannot write twice.

abstract class _$BillActionsController
    extends $Notifier<MutationState<MaterialBill>> {
  late final _$args = ref.$arg as String;
  String get billId => _$args;

  MutationState<MaterialBill> build(String billId);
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
    element.handleCreate(ref, () => build(_$args));
  }
}
