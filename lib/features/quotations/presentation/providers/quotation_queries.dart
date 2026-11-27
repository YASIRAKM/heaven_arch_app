import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_template.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotations_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quotation_queries.g.dart';

/// Read state of the quotations screens. Each provider rethrows a use case
/// [Failure] as its `AsyncError`, which the shared failure mapper renders.

/// The largest page the API serves; the picker loads one page and filters it
/// as the user types.
const int quotationProjectPageSize = PageRequest.maxPageSize;

// Every read opts out of Riverpod's automatic retry (`noAutoRetry`) and the
// screen offers Retry instead.

@Riverpod(retry: noAutoRetry)
Future<List<QuotationSummary>> projectQuotations(
  Ref ref,
  String projectId,
) async {
  ref.watch(ledgerRevisionProvider);
  return _unwrap(await ref.watch(getProjectQuotationsProvider).call(projectId));
}

@Riverpod(retry: noAutoRetry)
Future<Quotation> quotationDetail(Ref ref, String quotationId) async {
  ref
    ..watch(ledgerRevisionProvider)
    ..watch(dataRevisionProvider(DataTopic.projects))
    ..watch(dataRevisionProvider(DataTopic.clients))
    ..watch(dataRevisionProvider(DataTopic.clientNames));
  return _unwrap(await ref.watch(getQuotationProvider).call(quotationId));
}

@Riverpod(retry: noAutoRetry)
Future<List<QuotationTemplate>> quotationTemplates(Ref ref) async => _unwrap(
  await ref.watch(getQuotationTemplatesProvider).call(const NoParams()),
);

@Riverpod(retry: noAutoRetry)
Future<Paged<QuotationProject>> quotationProjectOptions(Ref ref) async {
  ref
    ..watch(dataRevisionProvider(DataTopic.projects))
    ..watch(dataRevisionProvider(DataTopic.clients))
    ..watch(dataRevisionProvider(DataTopic.clientNames));
  return _unwrap(
    await ref
        .watch(searchQuotationProjectsProvider)
        .call(const PageRequest(pageSize: quotationProjectPageSize)),
  );
}

/// The project a quotation belongs to, for its closed state. A closed
/// project refuses create, edit, approve and revise.
@Riverpod(retry: noAutoRetry)
Future<QuotationProject> quotationProject(Ref ref, String projectId) async {
  ref
    ..watch(dataRevisionProvider(DataTopic.projects))
    ..watch(dataRevisionProvider(DataTopic.clients))
    ..watch(dataRevisionProvider(DataTopic.clientNames));
  return _unwrap(await ref.watch(getQuotationProjectProvider).call(projectId));
}

/// Completes with the value, or fails with the [Failure] itself. A future
/// error rather than `throw`, because [Failure] is not an `Exception`.
Future<T> _unwrap<T>(Either<Failure, T> result) =>
    result.fold(Future<T>.error, Future<T>.value);
