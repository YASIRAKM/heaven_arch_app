import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/export_history_page.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/report_catalogue_page.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/report_preview_page.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/share_links_page.dart';

/// `/money/reports`: chooses what the URL describes. A preview of a family
/// the role cannot open, or the share links tab for a role that cannot
/// manage them, falls back to the catalogue (the API would refuse them).
class ReportsPage extends ConsumerWidget {
  const ReportsPage({required this.route, super.key});

  final ReportsRouteState route;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(currentUserRoleProvider);
    final family = route.family;
    if (family != null && family.isVisibleTo(role)) {
      return ReportPreviewPage(route: route, family: family);
    }
    final view = route.view == ReportsView.shares && !hasFullReportAccess(role)
        ? ReportsView.catalogue
        : route.view;
    return switch (view) {
      ReportsView.catalogue => ReportCataloguePage(route: route),
      ReportsView.exports => ExportHistoryPage(route: route),
      ReportsView.shares => ShareLinksPage(route: route),
    };
  }
}
