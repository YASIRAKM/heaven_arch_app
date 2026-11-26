// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cashbook_mutations.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Records a manual cash movement (idempotent).

@ProviderFor(CashEntryController)
final cashEntryControllerProvider = CashEntryControllerProvider._();

/// Records a manual cash movement (idempotent).
final class CashEntryControllerProvider
    extends $NotifierProvider<CashEntryController, AsyncValue<CashbookEntry?>> {
  /// Records a manual cash movement (idempotent).
  CashEntryControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cashEntryControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashEntryControllerHash();

  @$internal
  @override
  CashEntryController create() => CashEntryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<CashbookEntry?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<CashbookEntry?>>(value),
    );
  }
}

String _$cashEntryControllerHash() =>
    r'd097cc72002b76f79c59f8acb5f42afd1e60e912';

/// Records a manual cash movement (idempotent).

abstract class _$CashEntryController
    extends $Notifier<AsyncValue<CashbookEntry?>> {
  AsyncValue<CashbookEntry?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<CashbookEntry?>, AsyncValue<CashbookEntry?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CashbookEntry?>,
                AsyncValue<CashbookEntry?>
              >,
              AsyncValue<CashbookEntry?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Moves money between two own accounts (idempotent).

@ProviderFor(CashTransferController)
final cashTransferControllerProvider = CashTransferControllerProvider._();

/// Moves money between two own accounts (idempotent).
final class CashTransferControllerProvider
    extends
        $NotifierProvider<
          CashTransferController,
          AsyncValue<List<CashbookEntry>?>
        > {
  /// Moves money between two own accounts (idempotent).
  CashTransferControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cashTransferControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashTransferControllerHash();

  @$internal
  @override
  CashTransferController create() => CashTransferController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<CashbookEntry>?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<CashbookEntry>?>>(
        value,
      ),
    );
  }
}

String _$cashTransferControllerHash() =>
    r'4492b90447367323f4470921d3f5aa183fbe77a5';

/// Moves money between two own accounts (idempotent).

abstract class _$CashTransferController
    extends $Notifier<AsyncValue<List<CashbookEntry>?>> {
  AsyncValue<List<CashbookEntry>?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<CashbookEntry>?>,
              AsyncValue<List<CashbookEntry>?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<CashbookEntry>?>,
                AsyncValue<List<CashbookEntry>?>
              >,
              AsyncValue<List<CashbookEntry>?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Marks entries reconciled or unreconciled. Not idempotent on the server,
/// so it is never retried automatically. Data is the updated count.

@ProviderFor(CashReconcileController)
final cashReconcileControllerProvider = CashReconcileControllerProvider._();

/// Marks entries reconciled or unreconciled. Not idempotent on the server,
/// so it is never retried automatically. Data is the updated count.
final class CashReconcileControllerProvider
    extends $NotifierProvider<CashReconcileController, AsyncValue<int?>> {
  /// Marks entries reconciled or unreconciled. Not idempotent on the server,
  /// so it is never retried automatically. Data is the updated count.
  CashReconcileControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cashReconcileControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashReconcileControllerHash();

  @$internal
  @override
  CashReconcileController create() => CashReconcileController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<int?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<int?>>(value),
    );
  }
}

String _$cashReconcileControllerHash() =>
    r'950e2ea56ecfa90b6a3741bea53a75d4cc43feb8';

/// Marks entries reconciled or unreconciled. Not idempotent on the server,
/// so it is never retried automatically. Data is the updated count.

abstract class _$CashReconcileController extends $Notifier<AsyncValue<int?>> {
  AsyncValue<int?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<int?>, AsyncValue<int?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<int?>, AsyncValue<int?>>,
              AsyncValue<int?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Adds or edits a cash account. Not idempotent; never retried.

@ProviderFor(CashAccountFormController)
final cashAccountFormControllerProvider = CashAccountFormControllerProvider._();

/// Adds or edits a cash account. Not idempotent; never retried.
final class CashAccountFormControllerProvider
    extends
        $NotifierProvider<CashAccountFormController, AsyncValue<CashAccount?>> {
  /// Adds or edits a cash account. Not idempotent; never retried.
  CashAccountFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cashAccountFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashAccountFormControllerHash();

  @$internal
  @override
  CashAccountFormController create() => CashAccountFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<CashAccount?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<CashAccount?>>(value),
    );
  }
}

String _$cashAccountFormControllerHash() =>
    r'175e12344df2020db3cb157225d893427b86c8e3';

/// Adds or edits a cash account. Not idempotent; never retried.

abstract class _$CashAccountFormController
    extends $Notifier<AsyncValue<CashAccount?>> {
  AsyncValue<CashAccount?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CashAccount?>, AsyncValue<CashAccount?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CashAccount?>, AsyncValue<CashAccount?>>,
              AsyncValue<CashAccount?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
