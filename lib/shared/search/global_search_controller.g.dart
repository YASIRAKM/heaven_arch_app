// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'global_search_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Text in the shell's global search field. Module list pages may combine it
/// with their own filter, as the prototype's module pages do.

@ProviderFor(GlobalSearchController)
final globalSearchControllerProvider = GlobalSearchControllerProvider._();

/// Text in the shell's global search field. Module list pages may combine it
/// with their own filter, as the prototype's module pages do.
final class GlobalSearchControllerProvider
    extends $NotifierProvider<GlobalSearchController, String> {
  /// Text in the shell's global search field. Module list pages may combine it
  /// with their own filter, as the prototype's module pages do.
  GlobalSearchControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'globalSearchControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$globalSearchControllerHash();

  @$internal
  @override
  GlobalSearchController create() => GlobalSearchController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$globalSearchControllerHash() =>
    r'9a983a0ebdec686f2a278aad5f369978f2f4ed02';

/// Text in the shell's global search field. Module list pages may combine it
/// with their own filter, as the prototype's module pages do.

abstract class _$GlobalSearchController extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
