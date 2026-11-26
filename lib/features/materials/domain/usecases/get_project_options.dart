import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_lookup_repository.dart';

/// Projects to choose on a bill (only assigned ones for supervisors).
final class GetProjectOptions
    implements UseCase<List<ProjectOption>, NoParams> {
  const GetProjectOptions(this.repository);

  final MaterialLookupRepository repository;

  @override
  FutureEither<List<ProjectOption>> call(NoParams params) =>
      repository.getProjects();
}
