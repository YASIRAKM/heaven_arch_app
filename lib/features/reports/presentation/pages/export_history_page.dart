import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/report_export_flows.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/reports_navigation.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/export_action_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/export_history_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/report_mutation.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/export_history_view.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';

/// The export history tab (`GET /exports`). The page number is in the URL.
/// "Get link" fetches a fresh signed link (`GET /exports/{id}`) and shows
/// the result once the server answers.
class ExportHistoryPage extends ConsumerWidget {
  const ExportHistoryPage({required this.route, super.key});

  final ReportsRouteState route;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(exportLinkControllerProvider, (_, next) {
      switch (next) {
        case ReportMutationDone<ExportJob>(:final value):
          unawaited(showExportResult(context, ref, value));
        case ReportMutationFailed<ExportJob>(:final failure):
          context.showSnackBar(failureMessage(failure));
        case ReportMutationIdle<ExportJob>() ||
            ReportMutationRunning<ExportJob>():
          break;
      }
    });
    final role = ref.watch(currentUserRoleProvider);
    final linkBusy = ref.watch(exportLinkControllerProvider).isRunning;
    final page = route.page;
    return ExportHistoryView(
      exports: ref.watch(exportHistoryControllerProvider(page)),
      views: reportsViewOptions(
        context,
        selected: ReportsView.exports,
        role: role,
      ),
      ownOnly: !hasFullReportAccess(role),
      onPageChanged: (next) => context.go(
        route.copyWith(view: ReportsView.exports, page: next).location,
      ),
      onRetry: () => ref.invalidate(exportHistoryControllerProvider(page)),
      onGetLink: (job) {
        if (linkBusy) return;
        unawaited(
          ref.read(exportLinkControllerProvider.notifier).refresh(job.id),
        );
      },
      onRunPreview: () => unawaited(runReportPreview(context, role)),
    );
  }
}
