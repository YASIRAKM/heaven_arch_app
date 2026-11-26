// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Sign-in form. On success the session loads the account and the router
/// guard leaves the sign-in screen.

@ProviderFor(SignInController)
final signInControllerProvider = SignInControllerProvider._();

/// Sign-in form. On success the session loads the account and the router
/// guard leaves the sign-in screen.
final class SignInControllerProvider
    extends $NotifierProvider<SignInController, AuthFormState> {
  /// Sign-in form. On success the session loads the account and the router
  /// guard leaves the sign-in screen.
  SignInControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signInControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signInControllerHash();

  @$internal
  @override
  SignInController create() => SignInController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthFormState>(value),
    );
  }
}

String _$signInControllerHash() => r'3f6a7403d9ea8a58633113c2341035997dba4533';

/// Sign-in form. On success the session loads the account and the router
/// guard leaves the sign-in screen.

abstract class _$SignInController extends $Notifier<AuthFormState> {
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
