// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A stored file's metadata for the file viewer (`GET /files/{id}/info`).

@ProviderFor(FileInfoController)
final fileInfoControllerProvider = FileInfoControllerFamily._();

/// A stored file's metadata for the file viewer (`GET /files/{id}/info`).
final class FileInfoControllerProvider
    extends $AsyncNotifierProvider<FileInfoController, FileInfo> {
  /// A stored file's metadata for the file viewer (`GET /files/{id}/info`).
  FileInfoControllerProvider._({
    required FileInfoControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'fileInfoControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fileInfoControllerHash();

  @override
  String toString() {
    return r'fileInfoControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FileInfoController create() => FileInfoController();

  @override
  bool operator ==(Object other) {
    return other is FileInfoControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fileInfoControllerHash() =>
    r'22931fc2a94ababce60431aed65e9c1e53b7b9a7';

/// A stored file's metadata for the file viewer (`GET /files/{id}/info`).

final class FileInfoControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          FileInfoController,
          AsyncValue<FileInfo>,
          FileInfo,
          FutureOr<FileInfo>,
          String
        > {
  FileInfoControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'fileInfoControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A stored file's metadata for the file viewer (`GET /files/{id}/info`).

  FileInfoControllerProvider call(String fileId) =>
      FileInfoControllerProvider._(argument: fileId, from: this);

  @override
  String toString() => r'fileInfoControllerProvider';
}

/// A stored file's metadata for the file viewer (`GET /files/{id}/info`).

abstract class _$FileInfoController extends $AsyncNotifier<FileInfo> {
  late final _$args = ref.$arg as String;
  String get fileId => _$args;

  FutureOr<FileInfo> build(String fileId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<FileInfo>, FileInfo>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<FileInfo>, FileInfo>,
              AsyncValue<FileInfo>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// Opens or saves files. One action at a time: a second tap while one is
/// running is ignored, so a slow download is not started twice.

@ProviderFor(FileActionController)
final fileActionControllerProvider = FileActionControllerProvider._();

/// Opens or saves files. One action at a time: a second tap while one is
/// running is ignored, so a slow download is not started twice.
final class FileActionControllerProvider
    extends
        $NotifierProvider<
          FileActionController,
          MutationState<FileActionOutcome>
        > {
  /// Opens or saves files. One action at a time: a second tap while one is
  /// running is ignored, so a slow download is not started twice.
  FileActionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fileActionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fileActionControllerHash();

  @$internal
  @override
  FileActionController create() => FileActionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MutationState<FileActionOutcome> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MutationState<FileActionOutcome>>(
        value,
      ),
    );
  }
}

String _$fileActionControllerHash() =>
    r'a7edd330c73e18c3ccc1a30aea4b9becc6efc925';

/// Opens or saves files. One action at a time: a second tap while one is
/// running is ignored, so a slow download is not started twice.

abstract class _$FileActionController
    extends $Notifier<MutationState<FileActionOutcome>> {
  MutationState<FileActionOutcome> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              MutationState<FileActionOutcome>,
              MutationState<FileActionOutcome>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                MutationState<FileActionOutcome>,
                MutationState<FileActionOutcome>
              >,
              MutationState<FileActionOutcome>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
