// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_password_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Change password form. Success revokes every session and the repository
/// clears the local tokens, so the session ends at once: an active session
/// with no tokens would leave the shell up while every request fails. The
/// router guard then shows sign-in with the password-changed notice.

@ProviderFor(ChangePasswordController)
final changePasswordControllerProvider = ChangePasswordControllerProvider._();

/// Change password form. Success revokes every session and the repository
/// clears the local tokens, so the session ends at once: an active session
/// with no tokens would leave the shell up while every request fails. The
/// router guard then shows sign-in with the password-changed notice.
final class ChangePasswordControllerProvider
    extends $NotifierProvider<ChangePasswordController, AuthFormState> {
  /// Change password form. Success revokes every session and the repository
  /// clears the local tokens, so the session ends at once: an active session
  /// with no tokens would leave the shell up while every request fails. The
  /// router guard then shows sign-in with the password-changed notice.
  ChangePasswordControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'changePasswordControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$changePasswordControllerHash();

  @$internal
  @override
  ChangePasswordController create() => ChangePasswordController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthFormState>(value),
    );
  }
}

String _$changePasswordControllerHash() =>
    r'47e1840bbcac9006ae6e68ab4e6c5223b1908ae8';

/// Change password form. Success revokes every session and the repository
/// clears the local tokens, so the session ends at once: an active session
/// with no tokens would leave the shell up while every request fails. The
/// router guard then shows sign-in with the password-changed notice.

abstract class _$ChangePasswordController extends $Notifier<AuthFormState> {
  AuthFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AuthFormState, AuthFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthFormState, AuthFormState>,
              AuthFormState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
