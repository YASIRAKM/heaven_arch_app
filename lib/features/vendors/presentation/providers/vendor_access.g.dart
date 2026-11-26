// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_access.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the signed-in role may manage vendors and read their statements
/// and payments: Owner and Administrator (`ManageOperations` in the API).
/// No session fails closed. This only chooses what to show; the API enforces.

@ProviderFor(canManageVendors)
final canManageVendorsProvider = CanManageVendorsProvider._();

/// Whether the signed-in role may manage vendors and read their statements
/// and payments: Owner and Administrator (`ManageOperations` in the API).
/// No session fails closed. This only chooses what to show; the API enforces.

final class CanManageVendorsProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the signed-in role may manage vendors and read their statements
  /// and payments: Owner and Administrator (`ManageOperations` in the API).
  /// No session fails closed. This only chooses what to show; the API enforces.
  CanManageVendorsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'canManageVendorsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$canManageVendorsHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return canManageVendors(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$canManageVendorsHash() => r'c6c97abc00212a1a1045a9a084428f133e63ca17';
