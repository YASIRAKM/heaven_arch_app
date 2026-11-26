import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_projects_link.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settlement_queries.g.dart';

// Read state for the settlement screens. Every read opts out of automatic
// retry (`noAutoRetry`) and the screen offers Retry.

/// Returns the value or rethrows the [Failure] as the provider's error.
T settlementValue<T>(Either<Failure, T> result) => result.fold(
  (failure) => Error.throwWithStackTrace(failure, StackTrace.current),
  (value) => value,
);

/// One page of projects to settle (`GET /projects`).
@Riverpod(retry: noAutoRetry)
Future<Paged<Project>> settlementProjects(
  Ref ref,
  ProjectListQuery query,
) async {
  ref.watch(ledgerRevisionProvider);
  return settlementValue(
    await ref.watch(settlementProjectsListerProvider).call(query),
  );
}

/// The project a settlement belongs to (`GET /projects/{id}`).
@Riverpod(retry: noAutoRetry)
Future<ProjectDetail> settlementProject(Ref ref, String projectId) async {
  ref.watch(ledgerRevisionProvider);
  return settlementValue(
    await ref.watch(settlementProjectGetterProvider).call(projectId),
  );
}

/// The live reconciliation (`GET /projects/{id}/settlement-preview`).
@Riverpod(retry: noAutoRetry)
Future<Settlement> projectSettlementPreview(Ref ref, String projectId) async {
  ref.watch(ledgerRevisionProvider);
  return settlementValue(
    await ref.watch(getFullSettlementPreviewProvider).call(projectId),
  );
}

/// Saved snapshots of a project (`GET /projects/{id}/settlements`).
@Riverpod(retry: noAutoRetry)
Future<List<Settlement>> projectSettlementHistory(
  Ref ref,
  String projectId,
) async {
  ref.watch(ledgerRevisionProvider);
  return settlementValue(
    await ref.watch(getProjectSettlementsProvider).call(projectId),
  );
}

/// One saved settlement (`GET /settlements/{id}`).
@Riverpod(retry: noAutoRetry)
Future<Settlement> settlementDetail(Ref ref, String settlementId) async {
  ref.watch(ledgerRevisionProvider);
  return settlementValue(
    await ref.watch(getSettlementProvider).call(settlementId),
  );
}
