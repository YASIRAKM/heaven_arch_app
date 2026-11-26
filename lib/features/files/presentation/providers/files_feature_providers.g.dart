// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'files_feature_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(filesRemoteDataSource)
final filesRemoteDataSourceProvider = FilesRemoteDataSourceProvider._();

final class FilesRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          FilesRemoteDataSource,
          FilesRemoteDataSource,
          FilesRemoteDataSource
        >
    with $Provider<FilesRemoteDataSource> {
  FilesRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filesRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filesRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<FilesRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FilesRemoteDataSource create(Ref ref) {
    return filesRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FilesRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FilesRemoteDataSource>(value),
    );
  }
}

String _$filesRemoteDataSourceHash() =>
    r'c41d3c7d3896a37797277eaa4fc0c203fd4b46eb';

@ProviderFor(filesRepository)
final filesRepositoryProvider = FilesRepositoryProvider._();

final class FilesRepositoryProvider
    extends
        $FunctionalProvider<FilesRepository, FilesRepository, FilesRepository>
    with $Provider<FilesRepository> {
  FilesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filesRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filesRepositoryHash();

  @$internal
  @override
  $ProviderElement<FilesRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FilesRepository create(Ref ref) {
    return filesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FilesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FilesRepository>(value),
    );
  }
}

String _$filesRepositoryHash() => r'67ad50471c687b0dd81cc4d6069dca221dc2b76d';

@ProviderFor(getFileInfo)
final getFileInfoProvider = GetFileInfoProvider._();

final class GetFileInfoProvider
    extends $FunctionalProvider<GetFileInfo, GetFileInfo, GetFileInfo>
    with $Provider<GetFileInfo> {
  GetFileInfoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getFileInfoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getFileInfoHash();

  @$internal
  @override
  $ProviderElement<GetFileInfo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetFileInfo create(Ref ref) {
    return getFileInfo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetFileInfo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetFileInfo>(value),
    );
  }
}

String _$getFileInfoHash() => r'0e1060d028e8749d70eb75177a9ade751395df25';

@ProviderFor(saveFile)
final saveFileProvider = SaveFileProvider._();

final class SaveFileProvider
    extends $FunctionalProvider<SaveFile, SaveFile, SaveFile>
    with $Provider<SaveFile> {
  SaveFileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveFileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveFileHash();

  @$internal
  @override
  $ProviderElement<SaveFile> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SaveFile create(Ref ref) {
    return saveFile(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveFile value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveFile>(value),
    );
  }
}

String _$saveFileHash() => r'ed48eb8ee87b314a77996ef0faa2f3f5d81eef02';

@ProviderFor(openFile)
final openFileProvider = OpenFileProvider._();

final class OpenFileProvider
    extends $FunctionalProvider<OpenFile, OpenFile, OpenFile>
    with $Provider<OpenFile> {
  OpenFileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'openFileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$openFileHash();

  @$internal
  @override
  $ProviderElement<OpenFile> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OpenFile create(Ref ref) {
    return openFile(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OpenFile value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OpenFile>(value),
    );
  }
}

String _$openFileHash() => r'25e5ceb65a7753987e8b8762dd68f0c42159fb38';

/// For share-link UI in other features, through `app/di` bindings.

@ProviderFor(saveSharedFile)
final saveSharedFileProvider = SaveSharedFileProvider._();

/// For share-link UI in other features, through `app/di` bindings.

final class SaveSharedFileProvider
    extends $FunctionalProvider<SaveSharedFile, SaveSharedFile, SaveSharedFile>
    with $Provider<SaveSharedFile> {
  /// For share-link UI in other features, through `app/di` bindings.
  SaveSharedFileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveSharedFileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveSharedFileHash();

  @$internal
  @override
  $ProviderElement<SaveSharedFile> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SaveSharedFile create(Ref ref) {
    return saveSharedFile(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveSharedFile value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveSharedFile>(value),
    );
  }
}

String _$saveSharedFileHash() => r'b5f63bd69997f7aabfaab59705c4c5e955dd3b9c';
