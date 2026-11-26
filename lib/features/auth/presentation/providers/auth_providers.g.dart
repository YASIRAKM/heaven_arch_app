// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authRemoteDataSource)
final authRemoteDataSourceProvider = AuthRemoteDataSourceProvider._();

final class AuthRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          AuthRemoteDataSource,
          AuthRemoteDataSource,
          AuthRemoteDataSource
        >
    with $Provider<AuthRemoteDataSource> {
  AuthRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<AuthRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthRemoteDataSource create(Ref ref) {
    return authRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRemoteDataSource>(value),
    );
  }
}

String _$authRemoteDataSourceHash() =>
    r'842ee59bb5be73a4a5a3b907005608bb12a0cab3';

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'82a0c6efd43c942e8fd7f5b11188af9649ce2982';

@ProviderFor(signIn)
final signInProvider = SignInProvider._();

final class SignInProvider extends $FunctionalProvider<SignIn, SignIn, SignIn>
    with $Provider<SignIn> {
  SignInProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signInProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signInHash();

  @$internal
  @override
  $ProviderElement<SignIn> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SignIn create(Ref ref) {
    return signIn(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignIn value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignIn>(value),
    );
  }
}

String _$signInHash() => r'ca8e1ad18c74f1f61869d666372372b45b7b8594';

@ProviderFor(register)
final registerProvider = RegisterProvider._();

final class RegisterProvider
    extends $FunctionalProvider<Register, Register, Register>
    with $Provider<Register> {
  RegisterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registerHash();

  @$internal
  @override
  $ProviderElement<Register> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Register create(Ref ref) {
    return register(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Register value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Register>(value),
    );
  }
}

String _$registerHash() => r'11cbde9644d66ec9fdb0e654e25627c2d0e8b32c';

@ProviderFor(getAccount)
final getAccountProvider = GetAccountProvider._();

final class GetAccountProvider
    extends $FunctionalProvider<GetAccount, GetAccount, GetAccount>
    with $Provider<GetAccount> {
  GetAccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getAccountProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getAccountHash();

  @$internal
  @override
  $ProviderElement<GetAccount> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetAccount create(Ref ref) {
    return getAccount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetAccount value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetAccount>(value),
    );
  }
}

String _$getAccountHash() => r'41941d87984081f7a844c1fc236a83f9ead18981';

@ProviderFor(switchBusiness)
final switchBusinessProvider = SwitchBusinessProvider._();

final class SwitchBusinessProvider
    extends $FunctionalProvider<SwitchBusiness, SwitchBusiness, SwitchBusiness>
    with $Provider<SwitchBusiness> {
  SwitchBusinessProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'switchBusinessProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$switchBusinessHash();

  @$internal
  @override
  $ProviderElement<SwitchBusiness> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SwitchBusiness create(Ref ref) {
    return switchBusiness(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SwitchBusiness value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SwitchBusiness>(value),
    );
  }
}

String _$switchBusinessHash() => r'7f22c28365796d5f162f86a089b81b6356f3b038';

@ProviderFor(signOut)
final signOutProvider = SignOutProvider._();

final class SignOutProvider
    extends $FunctionalProvider<SignOut, SignOut, SignOut>
    with $Provider<SignOut> {
  SignOutProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signOutProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signOutHash();

  @$internal
  @override
  $ProviderElement<SignOut> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SignOut create(Ref ref) {
    return signOut(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignOut value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignOut>(value),
    );
  }
}

String _$signOutHash() => r'01973a8db9f699c97483ac36c6cfbd3b6af96d5b';

@ProviderFor(changePassword)
final changePasswordProvider = ChangePasswordProvider._();

final class ChangePasswordProvider
    extends $FunctionalProvider<ChangePassword, ChangePassword, ChangePassword>
    with $Provider<ChangePassword> {
  ChangePasswordProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'changePasswordProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$changePasswordHash();

  @$internal
  @override
  $ProviderElement<ChangePassword> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ChangePassword create(Ref ref) {
    return changePassword(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChangePassword value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChangePassword>(value),
    );
  }
}

String _$changePasswordHash() => r'635b5e4ae25cc75c7383aaea32724c08d043600c';

@ProviderFor(requestPasswordReset)
final requestPasswordResetProvider = RequestPasswordResetProvider._();

final class RequestPasswordResetProvider
    extends
        $FunctionalProvider<
          RequestPasswordReset,
          RequestPasswordReset,
          RequestPasswordReset
        >
    with $Provider<RequestPasswordReset> {
  RequestPasswordResetProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'requestPasswordResetProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$requestPasswordResetHash();

  @$internal
  @override
  $ProviderElement<RequestPasswordReset> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RequestPasswordReset create(Ref ref) {
    return requestPasswordReset(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RequestPasswordReset value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RequestPasswordReset>(value),
    );
  }
}

String _$requestPasswordResetHash() =>
    r'5722662af44868e08d21f49b2904c7b9bd77e46c';

@ProviderFor(resetPassword)
final resetPasswordProvider = ResetPasswordProvider._();

final class ResetPasswordProvider
    extends $FunctionalProvider<ResetPassword, ResetPassword, ResetPassword>
    with $Provider<ResetPassword> {
  ResetPasswordProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'resetPasswordProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$resetPasswordHash();

  @$internal
  @override
  $ProviderElement<ResetPassword> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ResetPassword create(Ref ref) {
    return resetPassword(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ResetPassword value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ResetPassword>(value),
    );
  }
}

String _$resetPasswordHash() => r'30873ed5d63efa6da58d17ec66f777061c1008ea';

@ProviderFor(hasSavedSession)
final hasSavedSessionProvider = HasSavedSessionProvider._();

final class HasSavedSessionProvider
    extends
        $FunctionalProvider<HasSavedSession, HasSavedSession, HasSavedSession>
    with $Provider<HasSavedSession> {
  HasSavedSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hasSavedSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hasSavedSessionHash();

  @$internal
  @override
  $ProviderElement<HasSavedSession> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HasSavedSession create(Ref ref) {
    return hasSavedSession(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HasSavedSession value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HasSavedSession>(value),
    );
  }
}

String _$hasSavedSessionHash() => r'40f9c3e7416808c8674c88eee4d83a73e71de283';
