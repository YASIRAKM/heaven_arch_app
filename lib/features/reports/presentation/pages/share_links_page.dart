import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/report_export_flows.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/reports_navigation.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/share_links_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/share_links_view.dart';

/// The share links tab (`GET /shares`). Owner and Administrator only;
/// `ReportsPage` does not build it for other roles.
class ShareLinksPage extends ConsumerWidget {
  const ShareLinksPage({required this.route, super.key});

  final ReportsRouteState route;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(currentUserRoleProvider);
    return ShareLinksView(
      shares: ref.watch(shareLinksControllerProvider),
      now: DateTime.now(),
      views: reportsViewOptions(
        context,
        selected: ReportsView.shares,
        role: role,
      ),
      onRetry: () => ref.invalidate(shareLinksControllerProvider),
      onManage: (link) =>
          unawaited(showShareLinkDetail(context, ref, link, allowRevoke: true)),
      onRunPreview: () => unawaited(runReportPreview(context, role)),
    );
  }
}
