import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/get_project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_project_bills.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'projects_queries.g.dart';

// Read state for the projects screens. Each provider runs one use case and
// surfaces its Failure as the AsyncValue error. Riverpod 3 retries failed
// providers forever by default; a 404 or 429 must not be hammered
// (`wiring.md`), so every read here opts out and the screen offers Retry.
//
// Clients and settlement change records these reads show but may not
// invalidate them, so the reads watch the matching `DataTopic` (F15).

/// Returns the value or rethrows the [Failure] as the provider's error.
T requireRight<T>(Either<Failure, T> result) => result.fold(
  (failure) => Error.throwWithStackTrace(failure, StackTrace.current),
  (value) => value,
);

/// One page of `GET /projects` for the filters in the URL.
@Riverpod(retry: noAutoRetry)
Future<Paged<Project>> projectsList(Ref ref, ProjectListQuery query) async {
  ref
    ..watch(ledgerRevisionProvider)
    ..watch(dataRevisionProvider(DataTopic.clientNames))
    ..watch(dataRevisionProvider(DataTopic.projects));
  return requireRight(await ref.watch(listProjectsProvider).call(query));
}

/// Server counts for the Projects metrics (`totalCount` of a one-row page
/// per status). For Site Supervisors and Viewers they count assigned
/// projects only, because the server filters the list.
@Riverpod(retry: noAutoRetry)
Future<ProjectStatusCounts> projectStatusCounts(Ref ref) async {
  ref
    ..watch(ledgerRevisionProvider)
    ..watch(dataRevisionProvider(DataTopic.projects));
  final list = ref.watch(listProjectsProvider);
  Future<int> count(ProjectStatus status) async => requireRight(
    await list(ProjectListQuery(pageSize: 1, status: status)),
  ).totalCount;
  final counts = await Future.wait([
    count(ProjectStatus.active),
    count(ProjectStatus.planned),
    count(ProjectStatus.onHold),
  ]);
  return ProjectStatusCounts(
    active: counts[0],
    planned: counts[1],
    onHold: counts[2],
  );
}

/// Counts of projects per status, as the server reports them.
final class ProjectStatusCounts {
  const ProjectStatusCounts({
    required this.active,
    required this.planned,
    required this.onHold,
  });

  final int active;
  final int planned;
  final int onHold;
}

@Riverpod(retry: noAutoRetry)
Future<ProjectDetail> projectDetail(Ref ref, String projectId) async {
  ref
    ..watch(ledgerRevisionProvider)
    ..watch(dataRevisionProvider(DataTopic.clientNames))
    ..watch(dataRevisionProvider(DataTopic.projects));
  return requireRight(await ref.watch(getProjectProvider).call(projectId));
}

@Riverpod(retry: noAutoRetry)
Future<ProjectLedger> projectLedger(
  Ref ref,
  ProjectLedgerParams params,
) async {
  ref.watch(ledgerRevisionProvider);
  return requireRight(await ref.watch(getProjectLedgerProvider).call(params));
}

@Riverpod(retry: noAutoRetry)
Future<List<ProjectQuotation>> projectQuotations(
  Ref ref,
  String projectId,
) async {
  ref.watch(ledgerRevisionProvider);
  return requireRight(
    await ref.watch(listProjectQuotationsProvider).call(projectId),
  );
}

@Riverpod(retry: noAutoRetry)
Future<Paged<ProjectBill>> projectBills(
  Ref ref,
  ProjectBillsParams params,
) async {
  ref.watch(ledgerRevisionProvider);
  return requireRight(await ref.watch(listProjectBillsProvider).call(params));
}

@Riverpod(retry: noAutoRetry)
Future<List<ProjectSettlement>> projectSettlements(
  Ref ref,
  String projectId,
) async {
  ref
    ..watch(ledgerRevisionProvider)
    ..watch(dataRevisionProvider(DataTopic.settlements));
  return requireRight(
    await ref.watch(listProjectSettlementsProvider).call(projectId),
  );
}

@Riverpod(retry: noAutoRetry)
Future<ProjectSettlement> settlementPreview(Ref ref, String projectId) async {
  ref
    ..watch(ledgerRevisionProvider)
    ..watch(dataRevisionProvider(DataTopic.settlements));
  return requireRight(
    await ref.watch(getSettlementPreviewProvider).call(projectId),
  );
}

@Riverpod(retry: noAutoRetry)
Future<List<ProjectAssignment>> projectAssignments(
  Ref ref,
  String projectId,
) async => requireRight(
  await ref.watch(listProjectAssignmentsProvider).call(projectId),
);

@Riverpod(retry: noAutoRetry)
Future<List<BusinessMember>> businessMembers(Ref ref) async => requireRight(
  await ref.watch(listBusinessMembersProvider).call(const NoParams()),
);

/// Clients a new project can belong to: active (not archived) only, since
/// the server rejects archived owners.
@Riverpod(retry: noAutoRetry)
Future<List<ClientOption>> clientOptions(Ref ref) async {
  ref.watch(dataRevisionProvider(DataTopic.clients));
  final page = requireRight(
    await ref.watch(listClientOptionsProvider).call(null),
  );
  return [
    for (final client in page.items)
      if (!client.isArchived) client,
  ];
}

/// The plan files (`GET /projects/{id}/attachments`). Each fetch carries
/// fresh signed links, so the Plans tab re-reads instead of reusing the
/// project detail's copy.
@Riverpod(retry: noAutoRetry)
Future<List<ProjectAttachment>> projectAttachments(
  Ref ref,
  String projectId,
) async {
  ref.watch(dataRevisionProvider(DataTopic.projects));
  return requireRight(
    await ref.watch(listProjectAttachmentsProvider).call(projectId),
  );
}
