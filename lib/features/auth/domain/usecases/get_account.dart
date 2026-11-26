import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/domain/entities/account.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';

/// Loads the signed-in person, their role and memberships.
final class GetAccount implements UseCase<Account, NoParams> {
  const GetAccount(this._repository);

  final AuthRepository _repository;

  @override
  FutureEither<Account> call(NoParams params) => _repository.getAccount();
}
