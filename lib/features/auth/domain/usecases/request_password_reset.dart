import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';

/// Asks the server to send a reset code to the email.
final class RequestPasswordReset implements UseCase<Unit, String> {
  const RequestPasswordReset(this._repository);

  final AuthRepository _repository;

  @override
  FutureEither<Unit> call(String params) =>
      _repository.requestPasswordReset(params);
}
