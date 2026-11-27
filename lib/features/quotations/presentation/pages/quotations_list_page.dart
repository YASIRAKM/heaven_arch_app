import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_list_filter.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_list_metrics.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_permissions.dart';
import 'package:heavens_architecture/features/quotations/presentation/pages/quotation_dialogs.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_list_search.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_queries.dart';
import 'package:heavens_architecture/features/quotations/presentation/quotations_query.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotations_list_view.dart';
import 'package:heavens_architecture/shared/search/global_search_controller.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/money/quotations?projectId=&status=`: binds the selected project's
/// quotations, the project picker, the role and the search text to
/// [QuotationsListView]. Project and status live in the URL so a refresh or a
/// shared link opens the same view.
class QuotationsListPage extends ConsumerWidget {
  const QuotationsListPage({
    required this.location,
    this.projectId,
    this.filter = QuotationListFilter.all,
    this.returnContext,
    super.key,
  });

  /// This page's own location, used as the way back from a detail.
  final String location;
  final String? projectId;
  final QuotationListFilter filter;
  final ReturnContext? returnContext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectId = this.projectId;
    final canManage = canManageQuotations(ref.watch(currentUserRoleProvider));
    final projects = ref.watch(quotationProjectOptionsProvider);
    final localSearch = ref.watch(quotationListSearchProvider);
    final globalSearch = ref.watch(globalSearchControllerProvider);
    final search = localSearch.trim().isNotEmpty ? localSearch : globalSearch;
    final rows = projectId == null
        ? const AsyncData<List<QuotationSummary>>([])
        : ref.watch(projectQuotationsProvider(projectId));
    final loaded = rows.value;
    // The selected project's own record, so a closed project is known even
    // when it is past the picker's first page.
    final projectClosed =
        projectId != null &&
        (ref.watch(quotationProjectProvider(projectId)).value?.isClosed ??
            false);
    return QuotationsListView(
      projects: projects,
      selectedProjectId: projectId,
      records: rows.whenData(
        (list) =>
            _asPage(filterQuotations(list, filter: filter, search: search)),
      ),
      metrics: projectId == null || loaded == null
          ? null
          : QuotationListMetrics.from(loaded),
      filter: filter,
      search: localSearch,
      returnContext: returnContext,
      onReturn: returnContext == null
          ? null
          : () => context.go(returnContext!.path),
      onProjectSelected: (id) => _go(context, projectId: id, filter: filter),
      onFilterChanged: (f) => _go(context, projectId: projectId, filter: f),
      onSearchChanged: ref.read(quotationListSearchProvider.notifier).update,
      onClearFilters: () {
        ref.read(quotationListSearchProvider.notifier).clear();
        _go(context, projectId: projectId, filter: QuotationListFilter.all);
      },
      onOpen: (row) => context.goNamed(
        AppRoutes.quotationDetailName,
        pathParameters: {RouteParams.quotationId: row.id},
        queryParameters: ReturnContext(
          path: location,
          label: QuotationsListView.title,
        ).toQueryParameters(),
      ),
      onCreate: canManage ? () => _create(context, ref) : null,
      createBlockedReason: projectClosed ? quotationProjectClosedReason : null,
      onRetry: projectId == null
          ? null
          : () => ref.invalidate(projectQuotationsProvider(projectId)),
      onRetryProjects: () => ref.invalidate(quotationProjectOptionsProvider),
    );
  }

  Future<void> _create(BuildContext context, WidgetRef ref) async {
    final projectId = this.projectId;
    if (projectId == null) return;
    final project =
        ref.read(quotationProjectProvider(projectId)).value ??
        ref
            .read(quotationProjectOptionsProvider)
            .value
            ?.items
            .where((p) => p.id == projectId)
            .firstOrNull;
    final saved = await showQuotationBuilder(
      context,
      ref,
      projectId: projectId,
      projectName: project == null
          ? 'Selected project'
          : '${project.name} · ${project.clientName}',
    );
    if (saved == null || !context.mounted) return;
    context
      ..showSnackBar(
        'Draft ${saved.quotationNumber} saved. It has no ledger effect.',
      )
      ..goNamed(
        AppRoutes.quotationDetailName,
        pathParameters: {RouteParams.quotationId: saved.id},
        queryParameters: ReturnContext(
          path: location,
          label: QuotationsListView.title,
        ).toQueryParameters(),
      );
  }

  void _go(
    BuildContext context, {
    required String? projectId,
    required QuotationListFilter filter,
  }) => context.goNamed(
    AppRoutes.quotationsName,
    queryParameters: {
      ...QuotationsQuery.build(projectId: projectId, filter: filter),
      ...?returnContext?.toQueryParameters(),
    },
  );

  static Paged<QuotationSummary> _asPage(List<QuotationSummary> rows) => Paged(
    items: rows,
    page: 1,
    pageSize: rows.length,
    totalCount: rows.length,
    totalPages: 1,
  );
}
