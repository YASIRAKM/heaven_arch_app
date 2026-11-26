// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'materials_list_query_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds search and page for a list scope such as `bills:draft`. Search is
/// debounced so typing does not send a request per keystroke.

@ProviderFor(MaterialsListQueryController)
final materialsListQueryControllerProvider =
    MaterialsListQueryControllerFamily._();

/// Holds search and page for a list scope such as `bills:draft`. Search is
/// debounced so typing does not send a request per keystroke.
final class MaterialsListQueryControllerProvider
    extends $NotifierProvider<MaterialsListQueryController, ListQueryState> {
  /// Holds search and page for a list scope such as `bills:draft`. Search is
  /// debounced so typing does not send a request per keystroke.
  MaterialsListQueryControllerProvider._({
    required MaterialsListQueryControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'materialsListQueryControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$materialsListQueryControllerHash();

  @override
  String toString() {
    return r'materialsListQueryControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MaterialsListQueryController create() => MaterialsListQueryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListQueryState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListQueryState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is MaterialsListQueryControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$materialsListQueryControllerHash() =>
    r'4471d944b257a2dc319998b5b37e0f84f6397adb';

/// Holds search and page for a list scope such as `bills:draft`. Search is
/// debounced so typing does not send a request per keystroke.

final class MaterialsListQueryControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          MaterialsListQueryController,
          ListQueryState,
          ListQueryState,
          ListQueryState,
          String
        > {
  MaterialsListQueryControllerFamily._()
    : super(
        retry: null,
        name: r'materialsListQueryControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Holds search and page for a list scope such as `bills:draft`. Search is
  /// debounced so typing does not send a request per keystroke.

  MaterialsListQueryControllerProvider call(String scope) =>
      MaterialsListQueryControllerProvider._(argument: scope, from: this);

  @override
  String toString() => r'materialsListQueryControllerProvider';
}

/// Holds search and page for a list scope such as `bills:draft`. Search is
/// debounced so typing does not send a request per keystroke.

abstract class _$MaterialsListQueryController
    extends $Notifier<ListQueryState> {
  late final _$args = ref.$arg as String;
  String get scope => _$args;

  ListQueryState build(String scope);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<ListQueryState, ListQueryState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ListQueryState, ListQueryState>,
              ListQueryState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
