// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share_links_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The business's share links (`GET /shares`). Owner and Administrator only.

@ProviderFor(ShareLinksController)
final shareLinksControllerProvider = ShareLinksControllerProvider._();

/// The business's share links (`GET /shares`). Owner and Administrator only.
final class ShareLinksControllerProvider
    extends $AsyncNotifierProvider<ShareLinksController, List<ShareLink>> {
  /// The business's share links (`GET /shares`). Owner and Administrator only.
  ShareLinksControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'shareLinksControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shareLinksControllerHash();

  @$internal
  @override
  ShareLinksController create() => ShareLinksController();
}

String _$shareLinksControllerHash() =>
    r'd801ed43fab84e79d8013cd3138cc7a1cbd9c439';

/// The business's share links (`GET /shares`). Owner and Administrator only.

abstract class _$ShareLinksController extends $AsyncNotifier<List<ShareLink>> {
  FutureOr<List<ShareLink>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<ShareLink>>, List<ShareLink>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ShareLink>>, List<ShareLink>>,
              AsyncValue<List<ShareLink>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
