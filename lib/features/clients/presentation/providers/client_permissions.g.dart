// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_permissions.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(canManageClientsForSession)
final canManageClientsForSessionProvider =
    CanManageClientsForSessionProvider._();

final class CanManageClientsForSessionProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  CanManageClientsForSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'canManageClientsForSessionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$canManageClientsForSessionHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return canManageClientsForSession(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$canManageClientsForSessionHash() =>
    r'58cd25046aab3476a7fd4588f8387cb1b195fbe6';
