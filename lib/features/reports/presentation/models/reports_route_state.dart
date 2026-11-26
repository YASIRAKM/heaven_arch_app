import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

part 'reports_route_state.freezed.dart';

/// The tabs of the reports catalogue page.
enum ReportsView {
  catalogue('Catalogue'),
  exports('Export history'),
  shares('Share links')
  ;

  const ReportsView(this.label);

  final String label;
}

/// Everything `/money/reports` shows, read from and written to its URL, so a
/// web refresh or a shared link restores the same view (`wiring.md`).
///
/// With [family] set the page shows that report's preview; otherwise the
/// catalogue page with [view] selected.
@freezed
abstract class ReportsRouteState with _$ReportsRouteState {
  const factory ReportsRouteState({
    @Default(ReportsView.catalogue) ReportsView view,
    ReportFamily? family,
    ReportGroup? group,
    @Default('') String search,
    @Default(1) int page,
    DateTime? from,
    DateTime? to,
    String? clientId,
    String? projectId,
    String? vendorId,
    String? employeeId,
    String? vehicleId,
    String? accountId,
    ReturnContext? returnContext,
  }) = _ReportsRouteState;

  const ReportsRouteState._();

  /// Reads [uri]. Unknown or malformed values are ignored, so a stale link
  /// still opens something sensible.
  factory ReportsRouteState.fromUri(Uri uri) {
    final q = uri.queryParameters;
    String? id(String key) {
      final value = q[key]?.trim();
      return value == null || value.isEmpty ? null : value;
    }

    DateTime? date(String key) {
      final value = q[key];
      if (value == null) return null;
      try {
        return DateOnly.parse(value);
      } on FormatException {
        return null;
      }
    }

    final page = int.tryParse(q[ReportsQueryKeys.page] ?? '');
    return ReportsRouteState(
      view:
          ReportsView.values.asNameMap()[q[ReportsQueryKeys.view]] ??
          ReportsView.catalogue,
      family: ReportFamily.fromQueryValue(q[ReportsQueryKeys.report]),
      group: ReportGroup.values.asNameMap()[q[ReportsQueryKeys.group]],
      search: q[ReportsQueryKeys.search] ?? '',
      page: page == null || page < 1 ? 1 : page,
      from: date(ReportsQueryKeys.from),
      to: date(ReportsQueryKeys.to),
      clientId: id(ReportsQueryKeys.clientId),
      projectId: id(ReportsQueryKeys.projectId),
      vendorId: id(ReportsQueryKeys.vendorId),
      employeeId: id(ReportsQueryKeys.employeeId),
      vehicleId: id(ReportsQueryKeys.vehicleId),
      accountId: id(ReportsQueryKeys.accountId),
      returnContext: ReturnContext.fromUri(uri),
    );
  }

  /// The location for this state. Defaults are left out.
  String get location {
    final from = this.from;
    final to = this.to;
    final query = <String, String>{
      if (family case final family?) ReportsQueryKeys.report: family.queryValue,
      if (family == null && view != ReportsView.catalogue)
        ReportsQueryKeys.view: view.name,
      if (family == null) ReportsQueryKeys.group: ?group?.name,
      if (family == null && search.trim().isNotEmpty)
        ReportsQueryKeys.search: search,
      if (family == null && page > 1) ReportsQueryKeys.page: '$page',
      if (from != null) ReportsQueryKeys.from: DateOnly.format(from),
      if (to != null) ReportsQueryKeys.to: DateOnly.format(to),
      ReportsQueryKeys.clientId: ?clientId,
      ReportsQueryKeys.projectId: ?projectId,
      ReportsQueryKeys.vendorId: ?vendorId,
      ReportsQueryKeys.employeeId: ?employeeId,
      ReportsQueryKeys.vehicleId: ?vehicleId,
      ReportsQueryKeys.accountId: ?accountId,
      ...?returnContext?.toQueryParameters(),
    };
    return Uri(
      path: AppRoutes.reports,
      queryParameters: query.isEmpty ? null : query,
    ).toString();
  }

  /// The report query for the selected family, keeping only the filters
  /// that family uses.
  ReportQuery get query {
    final kinds = family?.filterKinds ?? const <ReportLookupKind>[];
    String? keep(ReportLookupKind kind, String? value) =>
        kinds.contains(kind) ? value : null;
    return ReportQuery(
      from: from,
      to: to,
      projectId: keep(ReportLookupKind.project, projectId),
      vendorId: keep(ReportLookupKind.vendor, vendorId),
      employeeId: keep(ReportLookupKind.employee, employeeId),
      vehicleId: keep(ReportLookupKind.vehicle, vehicleId),
      accountId: keep(ReportLookupKind.account, accountId),
    );
  }

  /// A warning while a client is chosen without a project on a report the
  /// client does not filter, so the scope of the figures is not misread.
  /// Null otherwise.
  String? get clientScopeNotice {
    final scope = family?.clientOnlyScope;
    if (scope == null || clientId == null || projectId != null) return null;
    return '$scope until you choose a project. The client only narrows the '
        'project list.';
  }

  /// The selected id for a filter picker.
  String? selected(ReportLookupKind kind) => switch (kind) {
    ReportLookupKind.client => clientId,
    ReportLookupKind.project => projectId,
    ReportLookupKind.vendor => vendorId,
    ReportLookupKind.employee => employeeId,
    ReportLookupKind.vehicle => vehicleId,
    ReportLookupKind.account => accountId,
  };

  /// A copy with [kind] set to [id]. Changing the client clears the project,
  /// because the client scopes the project list.
  ReportsRouteState withSelection(ReportLookupKind kind, String? id) =>
      switch (kind) {
        ReportLookupKind.client => copyWith(clientId: id, projectId: null),
        ReportLookupKind.project => copyWith(projectId: id),
        ReportLookupKind.vendor => copyWith(vendorId: id),
        ReportLookupKind.employee => copyWith(employeeId: id),
        ReportLookupKind.vehicle => copyWith(vehicleId: id),
        ReportLookupKind.account => copyWith(accountId: id),
      };

  /// The catalogue location to return to from a preview: keeps nothing but
  /// the view, since filters belong to the preview.
  String get catalogueLocation => const ReportsRouteState().location;
}
