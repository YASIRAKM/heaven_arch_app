import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:heavens_architecture/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/change_password.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/get_account.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/has_saved_session.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/register.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/request_password_reset.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/reset_password.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/sign_in.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/sign_out.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/switch_business.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_providers.g.dart';

// Composition root of the Auth feature. Kept alive because the session they
// serve is app-wide (`riverpod.md`: session is a keepAlive singleton).

@Riverpod(keepAlive: true)
AuthRemoteDataSource authRemoteDataSource(Ref ref) =>
    AuthRemoteDataSourceImpl(ref.watch(apiClientProvider));

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => AuthRepositoryImpl(
  remote: ref.watch(authRemoteDataSourceProvider),
  tokens: ref.watch(tokenStoreProvider),
);

@Riverpod(keepAlive: true)
SignIn signIn(Ref ref) => SignIn(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
Register register(Ref ref) => Register(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
GetAccount getAccount(Ref ref) => GetAccount(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
SwitchBusiness switchBusiness(Ref ref) =>
    SwitchBusiness(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
SignOut signOut(Ref ref) => SignOut(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
ChangePassword changePassword(Ref ref) =>
    ChangePassword(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
RequestPasswordReset requestPasswordReset(Ref ref) =>
    RequestPasswordReset(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
ResetPassword resetPassword(Ref ref) =>
    ResetPassword(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
HasSavedSession hasSavedSession(Ref ref) =>
    HasSavedSession(ref.watch(authRepositoryProvider));
