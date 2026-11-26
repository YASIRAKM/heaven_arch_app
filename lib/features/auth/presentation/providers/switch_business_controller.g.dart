// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'switch_business_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Switches the session to another membership, then reloads the account.

@ProviderFor(SwitchBusinessController)
final switchBusinessControllerProvider = SwitchBusinessControllerProvider._();

/// Switches the session to another membership, then reloads the account.
final class SwitchBusinessControllerProvider
    extends $NotifierProvider<SwitchBusinessController, SwitchBusinessState> {
  /// Switches the session to another membership, then reloads the account.
  SwitchBusinessControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'switchBusinessControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$switchBusinessControllerHash();

  @$internal
  @override
  SwitchBusinessController create() => SwitchBusinessController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SwitchBusinessState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SwitchBusinessState>(value),
    );
  }
}

String _$switchBusinessControllerHash() =>
    r'7cd0da4f4530e4a8e321d19cb62b0a5f4846f562';

/// Switches the session to another membership, then reloads the account.

abstract class _$SwitchBusinessController
    extends $Notifier<SwitchBusinessState> {
  SwitchBusinessState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<SwitchBusinessState, SwitchBusinessState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SwitchBusinessState, SwitchBusinessState>,
              SwitchBusinessState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
