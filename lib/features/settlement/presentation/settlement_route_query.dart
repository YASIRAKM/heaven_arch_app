import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_filter.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_mapper.dart';

/// The settlement list state read from the URL, so a refresh or shared link
/// shows the same view. Invalid values fall back to the defaults.
@immutable
final class SettlementRouteState {
  const SettlementRouteState({
    this.projectId,
    this.filter = SettlementProjectFilter.all,
    this.search = '',
    this.page = 1,
  });

  factory SettlementRouteState.fromUri(Uri uri) {
    final q = uri.queryParameters;
    final projectId = q[SettlementQuery.projectId]?.trim();
    final page = int.tryParse(q[SettlementQuery.page] ?? '');
    return SettlementRouteState(
      projectId: projectId == null || projectId.isEmpty ? null : projectId,
      filter:
          SettlementProjectFilter.values
              .where((f) => f.name == q[SettlementQuery.status])
              .firstOrNull ??
          SettlementProjectFilter.all,
      search: q[SettlementQuery.search] ?? '',
      page: page == null || page < 1 ? 1 : page,
    );
  }

  /// Set when one project's settlement is open.
  final String? projectId;
  final SettlementProjectFilter filter;
  final String search;
  final int page;

  ProjectListQuery get listQuery => ProjectListQuery(
    page: page,
    search: search.trim().isEmpty ? null : search.trim(),
    status: projectStatusOfFilter(filter),
  );

  /// The list query; defaults are left out.
  Map<String, String> toQueryParameters() => {
    SettlementQuery.projectId: ?projectId,
    if (filter != SettlementProjectFilter.all)
      SettlementQuery.status: filter.name,
    if (search.trim().isNotEmpty) SettlementQuery.search: search.trim(),
    if (page > 1) SettlementQuery.page: '$page',
  };
}
