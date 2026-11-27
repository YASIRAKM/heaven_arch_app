import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cashbook_projects_link.g.dart';

/// Projects repository as Cashbook sees it (`F15` composition root).
/// Bound in `featureBindings`; isolated tests may leave it null to omit
/// project choices when recording a manual cash movement.
@riverpod
ProjectsRepository? cashbookProjectsRepository(Ref ref) => null;

/// Active and recent projects offered when linking a manual cash entry.
@Riverpod(retry: noAutoRetry)
Future<List<ModuleOption<String>>> cashbookProjectOptions(Ref ref) async {
  ref.watch(dataRevisionProvider(DataTopic.projects));
  final repository = ref.watch(cashbookProjectsRepositoryProvider);
  if (repository == null) return const [];
  final result = await repository.listProjects(
    const ProjectListQuery(pageSize: PageRequest.maxPageSize),
  );
  return result.fold(
    (failure) => Error.throwWithStackTrace(failure, StackTrace.current),
    (page) => [
      for (final project in page.items)
        ModuleOption<String>(
          value: project.id,
          label: '${project.name} · ${project.clientName}',
        ),
    ],
  );
}
