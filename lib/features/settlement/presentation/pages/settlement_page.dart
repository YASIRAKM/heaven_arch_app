import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_mapper.dart';
import 'package:heavens_architecture/features/settlement/presentation/pages/settlement_dialogs.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_permissions.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_queries.dart';
import 'package:heavens_architecture/features/settlement/presentation/settlement_route_query.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_project_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_projects_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/money/settlement`. Without `projectId` it lists projects (the API has
/// no business-wide settlement list); with `?projectId=…` it shows that
/// project's live reconciliation and saved snapshots. Filters, search and
/// page live in the URL.
class SettlementPage extends ConsumerStatefulWidget {
  const SettlementPage({required this.uri, super.key});

  final Uri uri;

  @override
  ConsumerState<SettlementPage> createState() => _SettlementPageState();
}

class _SettlementPageState extends ConsumerState<SettlementPage> {
  static const _searchDebounce = Duration(milliseconds: 300);

  Timer? _searchTimer;
  late String _search;

  SettlementRouteState get _state => SettlementRouteState.fromUri(widget.uri);
  ReturnContext? get _back => ReturnContext.fromUri(widget.uri);

  @override
  void initState() {
    super.initState();
    _search = _state.search;
  }

  @override
  void didUpdateWidget(SettlementPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_searchTimer?.isActive != true) _search = _state.search;
  }

  @override
  void dispose() {
    _searchTimer?.cancel();
    super.dispose();
  }

  void _go(SettlementRouteState next, {bool keepBack = true}) =>
      context.goNamed(
        AppRoutes.settlementName,
        queryParameters: {
          ...next.toQueryParameters(),
          if (keepBack) ...?_back?.toQueryParameters(),
        },
      );

  ReturnContext get _here =>
      ReturnContext(path: widget.uri.toString(), label: 'Settlement');

  void _onSearchChanged(String text) {
    setState(() => _search = text);
    _searchTimer?.cancel();
    _searchTimer = Timer(_searchDebounce, () {
      if (!mounted) return;
      final s = _state;
      _go(SettlementRouteState(filter: s.filter, search: text));
    });
  }

  void _openSettlement(SettlementViewData settlement) {
    final id = settlement.id;
    if (id == null) return;
    context.go(
      handoffLocation(
        GoRouter.of(context).namedLocation(
          AppRoutes.settlementDetailName,
          pathParameters: {RouteParams.settlementId: id},
        ),
        returnTo: _here,
      ),
    );
  }

  Future<void> _start(SettlementProjectViewData project) async {
    final saved = await showStartSettlementDialog(
      context,
      ref,
      project: project,
    );
    if (saved == null || !mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Draft settlement saved.')));
    _openSettlement(settlementViewData(saved));
  }

  @override
  Widget build(BuildContext context) {
    final state = _state;
    final projectId = state.projectId;
    if (projectId != null) return _projectView(projectId);
    final query = state.listQuery;
    return SettlementProjectsView(
      projects: ref
          .watch(settlementProjectsProvider(query))
          .whenData((page) => page.map(settlementProjectViewData)),
      filter: state.filter,
      onFilterChanged: (f) =>
          _go(SettlementRouteState(filter: f, search: state.search)),
      search: _search,
      onSearchChanged: _onSearchChanged,
      onClearFilters: () {
        _searchTimer?.cancel();
        setState(() => _search = '');
        _go(const SettlementRouteState());
      },
      onOpenProject: (project) => _go(
        SettlementRouteState(projectId: project.id),
        keepBack: false,
      ),
      onPageChanged: (page) => _go(
        SettlementRouteState(
          filter: state.filter,
          search: state.search,
          page: page,
        ),
      ),
      onRetry: () => ref.invalidate(settlementProjectsProvider(query)),
    );
  }

  Widget _projectView(String projectId) {
    final permissions = SettlementPermissions(
      ref.watch(currentUserRoleProvider),
    );
    final project = ref
        .watch(settlementProjectProvider(projectId))
        .whenData((d) => settlementProjectViewData(d.project));
    final loaded = project.value;
    final closed = loaded?.isClosed ?? false;
    final startReason =
        permissions.startDisabledReason ??
        (closed
            ? 'This project is closed. An Owner must reopen it first.'
            : null);
    final back = _back;
    return SettlementProjectView(
      project: project,
      preview: ref
          .watch(projectSettlementPreviewProvider(projectId))
          .whenData(settlementViewData),
      settlements: ref
          .watch(projectSettlementHistoryProvider(projectId))
          .whenData((list) => [for (final s in list) settlementViewData(s)]),
      onOpenSettlement: _openSettlement,
      onStartSettlement: startReason == null && loaded != null
          ? () => unawaited(_start(loaded))
          : null,
      startDisabledReason: startReason,
      returnContext: back,
      onReturn: back == null ? null : () => context.go(back.path),
      onBack: () => _go(const SettlementRouteState(), keepBack: false),
      onRetry: () => ref.invalidate(settlementProjectProvider(projectId)),
      onRetryPreview: () =>
          ref.invalidate(projectSettlementPreviewProvider(projectId)),
      onRetrySettlements: () =>
          ref.invalidate(projectSettlementHistoryProvider(projectId)),
    );
  }
}
