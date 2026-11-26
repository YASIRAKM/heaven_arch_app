// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_capture_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Picks bill photos or PDFs as bytes (so it works on web) and uploads them
/// as a new capture draft. Nothing is posted: the server only reads the
/// files and suggests a draft for review.

@ProviderFor(FileCaptureController)
final fileCaptureControllerProvider = FileCaptureControllerFamily._();

/// Picks bill photos or PDFs as bytes (so it works on web) and uploads them
/// as a new capture draft. Nothing is posted: the server only reads the
/// files and suggests a draft for review.
final class FileCaptureControllerProvider
    extends $NotifierProvider<FileCaptureController, FileCaptureState> {
  /// Picks bill photos or PDFs as bytes (so it works on web) and uploads them
  /// as a new capture draft. Nothing is posted: the server only reads the
  /// files and suggests a draft for review.
  FileCaptureControllerProvider._({
    required FileCaptureControllerFamily super.from,
    required FileCaptureKind super.argument,
  }) : super(
         retry: null,
         name: r'fileCaptureControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fileCaptureControllerHash();

  @override
  String toString() {
    return r'fileCaptureControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FileCaptureController create() => FileCaptureController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FileCaptureState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FileCaptureState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FileCaptureControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fileCaptureControllerHash() =>
    r'dfc90b823019cc192781690c7e6e3776d67743a1';

/// Picks bill photos or PDFs as bytes (so it works on web) and uploads them
/// as a new capture draft. Nothing is posted: the server only reads the
/// files and suggests a draft for review.

final class FileCaptureControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          FileCaptureController,
          FileCaptureState,
          FileCaptureState,
          FileCaptureState,
          FileCaptureKind
        > {
  FileCaptureControllerFamily._()
    : super(
        retry: null,
        name: r'fileCaptureControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Picks bill photos or PDFs as bytes (so it works on web) and uploads them
  /// as a new capture draft. Nothing is posted: the server only reads the
  /// files and suggests a draft for review.

  FileCaptureControllerProvider call(FileCaptureKind kind) =>
      FileCaptureControllerProvider._(argument: kind, from: this);

  @override
  String toString() => r'fileCaptureControllerProvider';
}

/// Picks bill photos or PDFs as bytes (so it works on web) and uploads them
/// as a new capture draft. Nothing is posted: the server only reads the
/// files and suggests a draft for review.

abstract class _$FileCaptureController extends $Notifier<FileCaptureState> {
  late final _$args = ref.$arg as FileCaptureKind;
  FileCaptureKind get kind => _$args;

  FileCaptureState build(FileCaptureKind kind);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<FileCaptureState, FileCaptureState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FileCaptureState, FileCaptureState>,
              FileCaptureState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
