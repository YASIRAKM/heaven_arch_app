import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/run_preview_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// The tabs of `/money/reports` the role can open. Share links are Owner and
/// Administrator only (`SharesController`, `ManageOperations`).
ModuleOptionSet<ReportsView> reportsViewOptions(
  BuildContext context, {
  required ReportsView selected,
  required UserRole? role,
}) => ModuleOptionSet<ReportsView>(
  options: [
    for (final view in ReportsView.values)
      if (view != ReportsView.shares || hasFullReportAccess(role))
        ModuleOption(value: view, label: view.label),
  ],
  selected: selected,
  onChanged: (view) => context.go(ReportsRouteState(view: view).location),
);

/// Asks for a report family and period, then opens that preview.
Future<void> runReportPreview(BuildContext context, UserRole? role) async {
  final choice = await showRecordFormDialog<ReportsRouteState>(
    context: context,
    builder: (_) =>
        RunPreviewDialog(families: ReportFamily.visible(role: role)),
  );
  if (choice == null || !context.mounted) return;
  context.go(choice.location);
}
