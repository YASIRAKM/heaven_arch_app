// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_mutations.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Saves a draft snapshot (not idempotent; never retried).

@ProviderFor(StartSettlementController)
final startSettlementControllerProvider = StartSettlementControllerProvider._();

/// Saves a draft snapshot (not idempotent; never retried).
final class StartSettlementControllerProvider
    extends
        $NotifierProvider<StartSettlementController, AsyncValue<Settlement?>> {
  /// Saves a draft snapshot (not idempotent; never retried).
  StartSettlementControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'startSettlementControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$startSettlementControllerHash();

  @$internal
  @override
  StartSettlementController create() => StartSettlementController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Settlement?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Settlement?>>(value),
    );
  }
}

String _$startSettlementControllerHash() =>
    r'58a722db690d718b25aeb452977fe853de639933';

/// Saves a draft snapshot (not idempotent; never retried).

abstract class _$StartSettlementController
    extends $Notifier<AsyncValue<Settlement?>> {
  AsyncValue<Settlement?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<Settlement?>, AsyncValue<Settlement?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Settlement?>, AsyncValue<Settlement?>>,
              AsyncValue<Settlement?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Finalizes a draft and closes its project (idempotent with the key).

@ProviderFor(FinalizeSettlementController)
final finalizeSettlementControllerProvider =
    FinalizeSettlementControllerProvider._();

/// Finalizes a draft and closes its project (idempotent with the key).
final class FinalizeSettlementControllerProvider
    extends
        $NotifierProvider<
          FinalizeSettlementController,
          AsyncValue<Settlement?>
        > {
  /// Finalizes a draft and closes its project (idempotent with the key).
  FinalizeSettlementControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'finalizeSettlementControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$finalizeSettlementControllerHash();

  @$internal
  @override
  FinalizeSettlementController create() => FinalizeSettlementController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Settlement?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Settlement?>>(value),
    );
  }
}

String _$finalizeSettlementControllerHash() =>
    r'09d3c06086ef281feca0246d005de9947899cae3';

/// Finalizes a draft and closes its project (idempotent with the key).

abstract class _$FinalizeSettlementController
    extends $Notifier<AsyncValue<Settlement?>> {
  AsyncValue<Settlement?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<Settlement?>, AsyncValue<Settlement?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Settlement?>, AsyncValue<Settlement?>>,
              AsyncValue<Settlement?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Reopens a closed project with an audited reason (Owner only; not
/// idempotent; never retried).

@ProviderFor(ReopenSettlementProjectController)
final reopenSettlementProjectControllerProvider =
    ReopenSettlementProjectControllerProvider._();

/// Reopens a closed project with an audited reason (Owner only; not
/// idempotent; never retried).
final class ReopenSettlementProjectControllerProvider
    extends
        $NotifierProvider<
          ReopenSettlementProjectController,
          AsyncValue<Project?>
        > {
  /// Reopens a closed project with an audited reason (Owner only; not
  /// idempotent; never retried).
  ReopenSettlementProjectControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reopenSettlementProjectControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$reopenSettlementProjectControllerHash();

  @$internal
  @override
  ReopenSettlementProjectController create() =>
      ReopenSettlementProjectController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Project?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Project?>>(value),
    );
  }
}

String _$reopenSettlementProjectControllerHash() =>
    r'4ef3b3ba8e7b29e0940dd2cc8bdbe362531b5025';

/// Reopens a closed project with an audited reason (Owner only; not
/// idempotent; never retried).

abstract class _$ReopenSettlementProjectController
    extends $Notifier<AsyncValue<Project?>> {
  AsyncValue<Project?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Project?>, AsyncValue<Project?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Project?>, AsyncValue<Project?>>,
              AsyncValue<Project?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
