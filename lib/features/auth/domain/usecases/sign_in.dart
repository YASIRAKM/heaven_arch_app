import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/domain/entities/sign_in_credentials.dart';
import 'package:heavens_architecture/features/auth/domain/entities/signed_in_user.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';

/// Signs in with email and password, optionally to a given business.
final class SignIn implements UseCase<SignedInUser, SignInCredentials> {
  const SignIn(this._repository);

  final AuthRepository _repository;

  @override
  FutureEither<SignedInUser> call(SignInCredentials params) =>
      _repository.signIn(params);
}
