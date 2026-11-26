import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/domain/entities/signed_in_user.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';

/// Moves the session to another business the person belongs to.
final class SwitchBusiness implements UseCase<SignedInUser, String> {
  const SwitchBusiness(this._repository);

  final AuthRepository _repository;

  @override
  FutureEither<SignedInUser> call(String params) =>
      _repository.switchBusiness(params);
}
