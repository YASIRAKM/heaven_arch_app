import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_access_repository.dart';

/// `GET /business/members` (Owner, Admin): who can be assigned.
final class ListBusinessMembers
    implements UseCase<List<BusinessMember>, NoParams> {
  const ListBusinessMembers(this._repository);

  final ProjectAccessRepository _repository;

  @override
  FutureEither<List<BusinessMember>> call(NoParams params) =>
      _repository.listMembers();
}
