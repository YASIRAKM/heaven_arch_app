// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share_action_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Creates a share link (`POST /shares`). Owner and Administrator only.

@ProviderFor(ShareActionController)
final shareActionControllerProvider = ShareActionControllerProvider._();

/// Creates a share link (`POST /shares`). Owner and Administrator only.
final class ShareActionControllerProvider
    extends
        $NotifierProvider<ShareActionController, ReportMutation<ShareLink>> {
  /// Creates a share link (`POST /shares`). Owner and Administrator only.
  ShareActionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shareActionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shareActionControllerHash();

  @$internal
  @override
  ShareActionController create() => ShareActionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReportMutation<ShareLink> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReportMutation<ShareLink>>(value),
    );
  }
}

String _$shareActionControllerHash() =>
    r'1b2f8d41e890ab68342e7c06e00f4624cf9a2656';

/// Creates a share link (`POST /shares`). Owner and Administrator only.

abstract class _$ShareActionController
    extends $Notifier<ReportMutation<ShareLink>> {
  ReportMutation<ShareLink> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<ReportMutation<ShareLink>, ReportMutation<ShareLink>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReportMutation<ShareLink>, ReportMutation<ShareLink>>,
              ReportMutation<ShareLink>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Revokes a share link (`DELETE /shares/{id}`). The state's value is the
/// revoked link's id.

@ProviderFor(RevokeShareController)
final revokeShareControllerProvider = RevokeShareControllerProvider._();

/// Revokes a share link (`DELETE /shares/{id}`). The state's value is the
/// revoked link's id.
final class RevokeShareControllerProvider
    extends $NotifierProvider<RevokeShareController, ReportMutation<String>> {
  /// Revokes a share link (`DELETE /shares/{id}`). The state's value is the
  /// revoked link's id.
  RevokeShareControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'revokeShareControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$revokeShareControllerHash();

  @$internal
  @override
  RevokeShareController create() => RevokeShareController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReportMutation<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReportMutation<String>>(value),
    );
  }
}

String _$revokeShareControllerHash() =>
    r'08b188db3e6756f0e92e584c812016ad445c3c47';

/// Revokes a share link (`DELETE /shares/{id}`). The state's value is the
/// revoked link's id.

abstract class _$RevokeShareController
    extends $Notifier<ReportMutation<String>> {
  ReportMutation<String> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<ReportMutation<String>, ReportMutation<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReportMutation<String>, ReportMutation<String>>,
              ReportMutation<String>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
