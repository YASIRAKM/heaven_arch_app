import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_change.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';

/// Changes the password; every session must sign in again.
final class ChangePassword implements UseCase<Unit, PasswordChange> {
  const ChangePassword(this._repository);

  final AuthRepository _repository;

  @override
  FutureEither<Unit> call(PasswordChange params) =>
      _repository.changePassword(params);
}
