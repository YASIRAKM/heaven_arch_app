// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'advances_mutations.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Records client cash received: project credit + cashbook inflow.

@ProviderFor(RecordClientAdvanceController)
final recordClientAdvanceControllerProvider =
    RecordClientAdvanceControllerProvider._();

/// Records client cash received: project credit + cashbook inflow.
final class RecordClientAdvanceControllerProvider
    extends
        $NotifierProvider<
          RecordClientAdvanceController,
          AsyncValue<ClientAdvance?>
        > {
  /// Records client cash received: project credit + cashbook inflow.
  RecordClientAdvanceControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordClientAdvanceControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordClientAdvanceControllerHash();

  @$internal
  @override
  RecordClientAdvanceController create() => RecordClientAdvanceController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<ClientAdvance?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<ClientAdvance?>>(value),
    );
  }
}

String _$recordClientAdvanceControllerHash() =>
    r'ef377f6ecf998e6c7ce27203697b5b906cf79ae8';

/// Records client cash received: project credit + cashbook inflow.

abstract class _$RecordClientAdvanceController
    extends $Notifier<AsyncValue<ClientAdvance?>> {
  AsyncValue<ClientAdvance?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<ClientAdvance?>, AsyncValue<ClientAdvance?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<ClientAdvance?>,
                AsyncValue<ClientAdvance?>
              >,
              AsyncValue<ClientAdvance?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Pays a salary advance: cashbook outflow + employee open balance.

@ProviderFor(PayEmployeeAdvanceController)
final payEmployeeAdvanceControllerProvider =
    PayEmployeeAdvanceControllerProvider._();

/// Pays a salary advance: cashbook outflow + employee open balance.
final class PayEmployeeAdvanceControllerProvider
    extends
        $NotifierProvider<
          PayEmployeeAdvanceController,
          AsyncValue<EmployeeAdvance?>
        > {
  /// Pays a salary advance: cashbook outflow + employee open balance.
  PayEmployeeAdvanceControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'payEmployeeAdvanceControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payEmployeeAdvanceControllerHash();

  @$internal
  @override
  PayEmployeeAdvanceController create() => PayEmployeeAdvanceController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<EmployeeAdvance?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<EmployeeAdvance?>>(value),
    );
  }
}

String _$payEmployeeAdvanceControllerHash() =>
    r'985a0dc9656452d8d2175f81d07019b96c768913';

/// Pays a salary advance: cashbook outflow + employee open balance.

abstract class _$PayEmployeeAdvanceController
    extends $Notifier<AsyncValue<EmployeeAdvance?>> {
  AsyncValue<EmployeeAdvance?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<EmployeeAdvance?>, AsyncValue<EmployeeAdvance?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<EmployeeAdvance?>,
                AsyncValue<EmployeeAdvance?>
              >,
              AsyncValue<EmployeeAdvance?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Cancels an open, unrecovered salary advance; the server reverses its
/// cash outflow. Not idempotent, so it is never retried automatically.

@ProviderFor(CancelEmployeeAdvanceController)
final cancelEmployeeAdvanceControllerProvider =
    CancelEmployeeAdvanceControllerProvider._();

/// Cancels an open, unrecovered salary advance; the server reverses its
/// cash outflow. Not idempotent, so it is never retried automatically.
final class CancelEmployeeAdvanceControllerProvider
    extends
        $NotifierProvider<
          CancelEmployeeAdvanceController,
          AsyncValue<EmployeeAdvance?>
        > {
  /// Cancels an open, unrecovered salary advance; the server reverses its
  /// cash outflow. Not idempotent, so it is never retried automatically.
  CancelEmployeeAdvanceControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cancelEmployeeAdvanceControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cancelEmployeeAdvanceControllerHash();

  @$internal
  @override
  CancelEmployeeAdvanceController create() => CancelEmployeeAdvanceController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<EmployeeAdvance?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<EmployeeAdvance?>>(value),
    );
  }
}

String _$cancelEmployeeAdvanceControllerHash() =>
    r'ba0fea4ff45cfdf0d7e733c3dc5a20f1f65c17fe';

/// Cancels an open, unrecovered salary advance; the server reverses its
/// cash outflow. Not idempotent, so it is never retried automatically.

abstract class _$CancelEmployeeAdvanceController
    extends $Notifier<AsyncValue<EmployeeAdvance?>> {
  AsyncValue<EmployeeAdvance?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<EmployeeAdvance?>, AsyncValue<EmployeeAdvance?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<EmployeeAdvance?>,
                AsyncValue<EmployeeAdvance?>
              >,
              AsyncValue<EmployeeAdvance?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
