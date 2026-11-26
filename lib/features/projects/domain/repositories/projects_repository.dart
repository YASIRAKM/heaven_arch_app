import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';

/// Project records: list, detail, create, edit and reopen (`/projects`,
/// `/clients/{id}/projects`), plus the client lookup the create form needs.
abstract interface class ProjectsRepository {
  FutureEither<Paged<Project>> listProjects(ProjectListQuery query);

  FutureEither<ProjectDetail> getProject(String projectId);

  FutureEither<Project> createProject({
    required String clientId,
    required ProjectDraft draft,
  });

  FutureEither<Project> updateProject({
    required String projectId,
    required ProjectDraft draft,
  });

  /// Owner only; the reason is audited.
  FutureEither<Project> reopenProject({
    required String projectId,
    required String reason,
  });

  /// Clients a project can be created under (archived clients excluded).
  FutureEither<Paged<ClientOption>> listClientOptions({String? search});
}
