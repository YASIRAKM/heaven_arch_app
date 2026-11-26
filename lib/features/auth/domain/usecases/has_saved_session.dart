import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';

/// Whether an earlier session can be restored at startup.
final class HasSavedSession implements UseCase<bool, NoParams> {
  const HasSavedSession(this._repository);

  final AuthRepository _repository;

  @override
  FutureEither<bool> call(NoParams params) => _repository.hasSavedSession();
}
