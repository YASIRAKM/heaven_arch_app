// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'files_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(filePickerService)
final filePickerServiceProvider = FilePickerServiceProvider._();

final class FilePickerServiceProvider
    extends
        $FunctionalProvider<
          FilePickerService,
          FilePickerService,
          FilePickerService
        >
    with $Provider<FilePickerService> {
  FilePickerServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filePickerServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filePickerServiceHash();

  @$internal
  @override
  $ProviderElement<FilePickerService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FilePickerService create(Ref ref) {
    return filePickerService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FilePickerService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FilePickerService>(value),
    );
  }
}

String _$filePickerServiceHash() => r'0314d2da6be954b7ea56d3233b410c704d54aa4a';

@ProviderFor(cameraCaptureService)
final cameraCaptureServiceProvider = CameraCaptureServiceProvider._();

final class CameraCaptureServiceProvider
    extends
        $FunctionalProvider<
          CameraCaptureService,
          CameraCaptureService,
          CameraCaptureService
        >
    with $Provider<CameraCaptureService> {
  CameraCaptureServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cameraCaptureServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cameraCaptureServiceHash();

  @$internal
  @override
  $ProviderElement<CameraCaptureService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CameraCaptureService create(Ref ref) {
    return cameraCaptureService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CameraCaptureService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CameraCaptureService>(value),
    );
  }
}

String _$cameraCaptureServiceHash() =>
    r'5f5ea3f8b5f1f6e39b7fde94805e0ee9904e24c0';

@ProviderFor(voiceRecorderService)
final voiceRecorderServiceProvider = VoiceRecorderServiceProvider._();

final class VoiceRecorderServiceProvider
    extends
        $FunctionalProvider<
          VoiceRecorderService,
          VoiceRecorderService,
          VoiceRecorderService
        >
    with $Provider<VoiceRecorderService> {
  VoiceRecorderServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'voiceRecorderServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$voiceRecorderServiceHash();

  @$internal
  @override
  $ProviderElement<VoiceRecorderService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VoiceRecorderService create(Ref ref) {
    return voiceRecorderService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VoiceRecorderService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VoiceRecorderService>(value),
    );
  }
}

String _$voiceRecorderServiceHash() =>
    r'289c6aa74ccaf4f7ca0a5749e26cf2fa63bfeffd';

@ProviderFor(voiceSpeechService)
final voiceSpeechServiceProvider = VoiceSpeechServiceProvider._();

final class VoiceSpeechServiceProvider
    extends
        $FunctionalProvider<
          VoiceSpeechService,
          VoiceSpeechService,
          VoiceSpeechService
        >
    with $Provider<VoiceSpeechService> {
  VoiceSpeechServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'voiceSpeechServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$voiceSpeechServiceHash();

  @$internal
  @override
  $ProviderElement<VoiceSpeechService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VoiceSpeechService create(Ref ref) {
    return voiceSpeechService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VoiceSpeechService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VoiceSpeechService>(value),
    );
  }
}

String _$voiceSpeechServiceHash() =>
    r'89d32036d46bf102c43257a82e6040d46dfbe5c4';

@ProviderFor(fileSaver)
final fileSaverProvider = FileSaverProvider._();

final class FileSaverProvider
    extends $FunctionalProvider<FileSaver, FileSaver, FileSaver>
    with $Provider<FileSaver> {
  FileSaverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fileSaverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fileSaverHash();

  @$internal
  @override
  $ProviderElement<FileSaver> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FileSaver create(Ref ref) {
    return fileSaver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FileSaver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FileSaver>(value),
    );
  }
}

String _$fileSaverHash() => r'a672eb59db2f11cf6746840c0ef3f4493d0e6a92';

@ProviderFor(externalLinkLauncher)
final externalLinkLauncherProvider = ExternalLinkLauncherProvider._();

final class ExternalLinkLauncherProvider
    extends
        $FunctionalProvider<
          ExternalLinkLauncher,
          ExternalLinkLauncher,
          ExternalLinkLauncher
        >
    with $Provider<ExternalLinkLauncher> {
  ExternalLinkLauncherProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'externalLinkLauncherProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$externalLinkLauncherHash();

  @$internal
  @override
  $ProviderElement<ExternalLinkLauncher> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExternalLinkLauncher create(Ref ref) {
    return externalLinkLauncher(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExternalLinkLauncher value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExternalLinkLauncher>(value),
    );
  }
}

String _$externalLinkLauncherHash() =>
    r'b8d1285b95648f7ec8bde7e8e018370982724584';

@ProviderFor(fileDownloader)
final fileDownloaderProvider = FileDownloaderProvider._();

final class FileDownloaderProvider
    extends $FunctionalProvider<FileDownloader, FileDownloader, FileDownloader>
    with $Provider<FileDownloader> {
  FileDownloaderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fileDownloaderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fileDownloaderHash();

  @$internal
  @override
  $ProviderElement<FileDownloader> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FileDownloader create(Ref ref) {
    return fileDownloader(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FileDownloader value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FileDownloader>(value),
    );
  }
}

String _$fileDownloaderHash() => r'3d7939c91d0d3821ea85aedbb584164110554d44';
