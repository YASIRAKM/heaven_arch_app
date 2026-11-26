// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_revision.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Revision counter per [DataTopic]. Reads watch it; writers call [bump]
/// after the server has confirmed a write, never optimistically.

@ProviderFor(DataRevision)
final dataRevisionProvider = DataRevisionFamily._();

/// Revision counter per [DataTopic]. Reads watch it; writers call [bump]
/// after the server has confirmed a write, never optimistically.
final class DataRevisionProvider extends $NotifierProvider<DataRevision, int> {
  /// Revision counter per [DataTopic]. Reads watch it; writers call [bump]
  /// after the server has confirmed a write, never optimistically.
  DataRevisionProvider._({
    required DataRevisionFamily super.from,
    required DataTopic super.argument,
  }) : super(
         retry: null,
         name: r'dataRevisionProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dataRevisionHash();

  @override
  String toString() {
    return r'dataRevisionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DataRevision create() => DataRevision();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is DataRevisionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dataRevisionHash() => r'95b6e61916ec173e85339fe13714be9ebbd41f8a';

/// Revision counter per [DataTopic]. Reads watch it; writers call [bump]
/// after the server has confirmed a write, never optimistically.

final class DataRevisionFamily extends $Family
    with $ClassFamilyOverride<DataRevision, int, int, int, DataTopic> {
  DataRevisionFamily._()
    : super(
        retry: null,
        name: r'dataRevisionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Revision counter per [DataTopic]. Reads watch it; writers call [bump]
  /// after the server has confirmed a write, never optimistically.

  DataRevisionProvider call(DataTopic topic) =>
      DataRevisionProvider._(argument: topic, from: this);

  @override
  String toString() => r'dataRevisionProvider';
}

/// Revision counter per [DataTopic]. Reads watch it; writers call [bump]
/// after the server has confirmed a write, never optimistically.

abstract class _$DataRevision extends $Notifier<int> {
  late final _$args = ref.$arg as DataTopic;
  DataTopic get topic => _$args;

  int build(DataTopic topic);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
