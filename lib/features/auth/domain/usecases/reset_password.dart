import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_reset.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';

/// Sets a new password with an emailed code.
final class ResetPassword implements UseCase<Unit, PasswordReset> {
  const ResetPassword(this._repository);

  final AuthRepository _repository;

  @override
  FutureEither<Unit> call(PasswordReset params) =>
      _repository.resetPassword(params);
}
