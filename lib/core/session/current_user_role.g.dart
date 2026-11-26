// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_user_role.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in member's role, read by any feature for role-aware UI.
///
/// It lives in `core/` because every feature needs it and features may not
/// import each other's presentation layer. The session owner (auth wiring)
/// publishes the role here with [CurrentUserRole.update]. `null` means no
/// session is known; the shell then shows only modules every member can read
/// (fails closed, like [UserRole.unknown]).

@ProviderFor(CurrentUserRole)
final currentUserRoleProvider = CurrentUserRoleProvider._();

/// The signed-in member's role, read by any feature for role-aware UI.
///
/// It lives in `core/` because every feature needs it and features may not
/// import each other's presentation layer. The session owner (auth wiring)
/// publishes the role here with [CurrentUserRole.update]. `null` means no
/// session is known; the shell then shows only modules every member can read
/// (fails closed, like [UserRole.unknown]).
final class CurrentUserRoleProvider
    extends $NotifierProvider<CurrentUserRole, UserRole?> {
  /// The signed-in member's role, read by any feature for role-aware UI.
  ///
  /// It lives in `core/` because every feature needs it and features may not
  /// import each other's presentation layer. The session owner (auth wiring)
  /// publishes the role here with [CurrentUserRole.update]. `null` means no
  /// session is known; the shell then shows only modules every member can read
  /// (fails closed, like [UserRole.unknown]).
  CurrentUserRoleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentUserRoleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentUserRoleHash();

  @$internal
  @override
  CurrentUserRole create() => CurrentUserRole();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserRole? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserRole?>(value),
    );
  }
}

String _$currentUserRoleHash() => r'd723915ffe8ea898d8553a52ef12cd749762ce05';

/// The signed-in member's role, read by any feature for role-aware UI.
///
/// It lives in `core/` because every feature needs it and features may not
/// import each other's presentation layer. The session owner (auth wiring)
/// publishes the role here with [CurrentUserRole.update]. `null` means no
/// session is known; the shell then shows only modules every member can read
/// (fails closed, like [UserRole.unknown]).

abstract class _$CurrentUserRole extends $Notifier<UserRole?> {
  UserRole? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<UserRole?, UserRole?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<UserRole?, UserRole?>,
              UserRole?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
