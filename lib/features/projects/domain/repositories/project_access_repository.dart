import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';

/// Who can see a project: assignments of Site Supervisors and Viewers.
abstract interface class ProjectAccessRepository {
  FutureEither<List<ProjectAssignment>> listAssignments(String projectId);

  FutureEither<ProjectAssignment> assignMember({
    required String projectId,
    required String userId,
  });

  FutureEither<Unit> unassignMember({
    required String projectId,
    required String userId,
  });

  /// Business members to choose from (Owner and Administrator only).
  FutureEither<List<BusinessMember>> listMembers();
}
