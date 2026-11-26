import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/domain/entities/registration.dart';
import 'package:heavens_architecture/features/auth/domain/entities/signed_in_user.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';

/// Creates a business and its owner account, then signs in.
final class Register implements UseCase<SignedInUser, Registration> {
  const Register(this._repository);

  final AuthRepository _repository;

  @override
  FutureEither<SignedInUser> call(Registration params) =>
      _repository.register(params);
}
