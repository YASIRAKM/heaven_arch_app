import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/rules/report_rules.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_result.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/export_form_dialog.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/report_export_flows.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/report_lookup_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/report_preview_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_filter_bar.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_lookup_field.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_preview_view.dart';

/// A report preview (`/money/reports?report=...`). Period and filters live
/// in the URL, so a refresh or a shared link shows the same report.
///
/// The report is requested only when the role's required record is chosen
/// and the period passes the API's rule, so a request the server would
/// certainly reject is never sent.
///
/// The text typed into each picker is kept here, not in the URL: it only
/// finds a record, and the chosen record is what the URL keeps.
class ReportPreviewPage extends ConsumerStatefulWidget {
  const ReportPreviewPage({
    required this.route,
    required this.family,
    super.key,
  });

  final ReportsRouteState route;

  /// `route.family`, already checked as visible to the role.
  final ReportFamily family;

  @override
  ConsumerState<ReportPreviewPage> createState() => _ReportPreviewPageState();
}

class _ReportPreviewPageState extends ConsumerState<ReportPreviewPage> {
  final _search = <ReportLookupKind, String>{};

  ReportsRouteState get route => widget.route;
  ReportFamily get family => widget.family;

  @override
  void didUpdateWidget(ReportPreviewPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.family != widget.family) _search.clear();
  }

  void _show(ReportsRouteState next) => context.go(next.location);

  ReportLookupQuery _lookupQuery(ReportLookupKind kind) => ReportLookupQuery(
    kind: kind,
    clientId: kind == ReportLookupKind.project ? route.clientId : null,
    search: _search[kind] ?? '',
  );

  void _onSearch(ReportLookupKind kind, String text) =>
      setState(() => _search[kind] = text);

  Future<void> _export(String? scopeNotice) async {
    final job = await showExportFormDialog(
      context,
      family: family,
      query: route.query,
      scopeNotice: scopeNotice,
    );
    if (job == null || !mounted) return;
    await showExportResult(context, ref, job);
  }

  @override
  Widget build(BuildContext context) {
    final role = ref.watch(currentUserRoleProvider);
    final subject = family.requiredSubject(role);
    final missing = subject != null && route.selected(subject) == null
        ? subject
        : null;
    final periodFailure = ReportRules.period(route.from, route.to);
    final request = ReportPreviewRequest(family: family, query: route.query);
    final report = missing == null && periodFailure == null
        ? ref.watch(reportPreviewControllerProvider(request))
        : null;
    // Only when figures will load: before that there is nothing to misread.
    final scopeNotice = report == null ? null : route.clientScopeNotice;

    final filterNames = <String, String>{};
    final pickers = <ReportPickerData>[];
    for (final kind in family.filterKinds) {
      final query = _lookupQuery(kind);
      final options = ref.watch(reportLookupControllerProvider(query));
      for (final option
          in options.value?.options ?? const <ReportLookupOption>[]) {
        filterNames[option.id] = option.label;
      }
      pickers.add(
        ReportPickerData(
          kind: kind,
          options: options,
          selectedId: route.selected(kind),
          isRequired: kind == subject,
          onChanged: (id) => _show(route.withSelection(kind, id)),
          onSearch: (text) => _onSearch(kind, text),
          onRetry: () => ref.invalidate(reportLookupControllerProvider(query)),
        ),
      );
    }

    final back = route.returnContext;
    final canExport = report != null && report.hasValue && !report.isLoading;
    return ReportPreviewView(
      family: family,
      report: report,
      missingSubject: missing,
      periodInvalid: periodFailure != null,
      filterNames: filterNames,
      backLabel: back?.label ?? 'reports',
      onBack: () => context.go(back?.path ?? route.catalogueLocation),
      onRetry: () => ref.invalidate(reportPreviewControllerProvider(request)),
      onExport: canExport ? () => unawaited(_export(scopeNotice)) : null,
      filters: ReportFilterBar(
        from: route.from,
        to: route.to,
        periodError: periodFailure?.fields.values.expand((m) => m).firstOrNull,
        onFromChanged: (date) => _show(route.copyWith(from: date)),
        onToChanged: (date) => _show(route.copyWith(to: date)),
        onClearDates: () => _show(route.copyWith(from: null, to: null)),
        scopeNotice: scopeNotice,
        pickers: pickers,
      ),
    );
  }
}
