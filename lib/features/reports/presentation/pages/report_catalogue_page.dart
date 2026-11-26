import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/reports_navigation.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_catalogue_view.dart';
import 'package:heavens_architecture/shared/search/global_search_controller.dart';

/// The catalogue tab. The catalogue is the API's report list filtered by
/// role, group and search; group and search live in the URL.
class ReportCataloguePage extends ConsumerStatefulWidget {
  const ReportCataloguePage({required this.route, super.key});

  final ReportsRouteState route;

  @override
  ConsumerState<ReportCataloguePage> createState() =>
      _ReportCataloguePageState();
}

class _ReportCataloguePageState extends ConsumerState<ReportCataloguePage> {
  static const _searchDelay = Duration(milliseconds: 350);

  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  void _show(ReportsRouteState state) => context.go(state.location);

  void _onSearchChanged(String text) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(_searchDelay, () {
      if (!mounted) return;
      final search = text.trim();
      if (search == widget.route.search) return;
      _show(widget.route.copyWith(search: search));
    });
  }

  @override
  Widget build(BuildContext context) {
    final route = widget.route;
    final role = ref.watch(currentUserRoleProvider);
    final global = ref.watch(globalSearchControllerProvider);
    final families = [
      for (final family in ReportFamily.visible(
        role: role,
        group: route.group,
        search: route.search,
      ))
        if (family.matches(global)) family,
    ];
    return ReportCatalogueView(
      families: families,
      availableCount: ReportFamily.visible(role: role).length,
      views: reportsViewOptions(
        context,
        selected: ReportsView.catalogue,
        role: role,
      ),
      group: route.group,
      search: route.search,
      isFiltered:
          route.group != null ||
          route.search.trim().isNotEmpty ||
          global.trim().isNotEmpty,
      onSearchChanged: _onSearchChanged,
      onGroupChanged: (group) => _show(route.copyWith(group: group)),
      onClearFilters: () {
        ref.read(globalSearchControllerProvider.notifier).clear();
        _show(const ReportsRouteState());
      },
      onOpenPreview: (family) => _show(ReportsRouteState(family: family)),
      onRunPreview: () => unawaited(runReportPreview(context, role)),
    );
  }
}
