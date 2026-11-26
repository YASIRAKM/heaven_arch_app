import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';

/// The catalogue filter groups (React `filters`: Projects, Operations, Money).
enum ReportGroup {
  projects('Projects'),
  operations('Operations'),
  money('Money')
  ;

  const ReportGroup(this.label);

  final String label;
}

/// Whether [role] has the API's `ManageOperations` access (Owner or
/// Administrator). A missing or unknown role fails closed.
bool hasFullReportAccess(UserRole? role) =>
    role == UserRole.owner || role == UserRole.administrator;

/// The report families the API serves (`/reports/*`), in catalogue order.
///
/// Labels and groups follow the prototype's catalogue (`modules.ts` and the
/// `isReportScope` grouping in `ModulePage.tsx`); access follows the API's
/// Access column and `ReportService.cs`. Families in the UX spec that have no
/// endpoint are not listed (see `docs/features/reports/02-logic.md`).
enum ReportFamily {
  projectStatement(
    label: 'Client / project ledger',
    scope: 'Approved credit, project debits and the running balance',
    filtersText: 'Date · client · project',
    groups: {ReportGroup.projects},
    exportType: ExportReportType.projectStatement,
    fullAccessOnly: false,
    filterKinds: [ReportLookupKind.client, ReportLookupKind.project],
  ),
  vendorStatement(
    label: 'Vendor statement',
    scope: 'Opening payable, bills, returns and payments',
    filtersText: 'Date · vendor',
    groups: {ReportGroup.projects, ReportGroup.money},
    exportType: ExportReportType.vendorStatement,
    fullAccessOnly: true,
    filterKinds: [ReportLookupKind.vendor],
  ),
  payroll(
    label: 'Attendance & payroll',
    scope: 'Attendance units, overtime and weekly pay by employee',
    filtersText: 'Date · employee',
    groups: {ReportGroup.operations},
    exportType: ExportReportType.payroll,
    fullAccessOnly: true,
    filterKinds: [ReportLookupKind.employee],
  ),
  cashbook(
    label: 'Cashbook / daybook',
    scope: 'Real cash and bank movements by account',
    filtersText: 'Date · account',
    groups: {ReportGroup.money},
    exportType: ExportReportType.cashbook,
    fullAccessOnly: true,
    filterKinds: [ReportLookupKind.account],
  ),
  vehicles(
    label: 'Vehicle income & cost',
    scope: 'Vehicle income, costs by category and margin',
    filtersText: 'Date · vehicle · project',
    groups: {ReportGroup.operations},
    exportType: ExportReportType.vehicles,
    fullAccessOnly: true,
    filterKinds: [
      ReportLookupKind.vehicle,
      ReportLookupKind.client,
      ReportLookupKind.project,
    ],
  ),
  profitLoss(
    label: 'Profit & loss',
    scope: 'Revenue, expenses and items kept out of profit and loss',
    filtersText: 'Date · client · project',
    groups: {ReportGroup.projects, ReportGroup.money},
    exportType: ExportReportType.profitLoss,
    fullAccessOnly: false,
    filterKinds: [ReportLookupKind.client, ReportLookupKind.project],
  ),
  dashboard(
    label: 'Business summary',
    scope: 'Projects, cash, payables and work awaiting review',
    filtersText: 'Date',
    groups: {ReportGroup.money},
    exportType: ExportReportType.dashboard,
    fullAccessOnly: true,
    filterKinds: [],
  )
  ;

  const ReportFamily({
    required this.label,
    required this.scope,
    required this.filtersText,
    required this.groups,
    required this.exportType,
    required this.fullAccessOnly,
    required this.filterKinds,
  });

  final String label;

  /// "What it covers".
  final String scope;

  /// "Available filters".
  final String filtersText;
  final Set<ReportGroup> groups;
  final ExportReportType exportType;

  /// Owner and Administrator only (`ManageOperations`).
  final bool fullAccessOnly;

  /// The pickers the preview shows, in order. A client picker scopes the
  /// project picker.
  final List<ReportLookupKind> filterKinds;

  /// What the figures cover while a client is chosen without a project.
  /// The API has no client filter (`ReportQuery` in `ReportContracts.cs`):
  /// `ProfitLossAsync` is business-wide and `VehiclesAsync` covers every
  /// project unless a project is sent. Null where the client cannot
  /// mislead (no client picker, or a project is required anyway).
  String? get clientOnlyScope => switch (this) {
    ReportFamily.profitLoss => 'These figures are business-wide',
    ReportFamily.vehicles => 'These figures cover every project',
    _ => null,
  };

  /// The URL value (`?report=projectStatement`).
  String get queryValue => name;

  static ReportFamily? fromQueryValue(String? value) {
    for (final family in values) {
      if (family.queryValue == value) return family;
    }
    return null;
  }

  bool isVisibleTo(UserRole? role) =>
      !fullAccessOnly || hasFullReportAccess(role);

  /// The record the report cannot run without, if any. Profit and loss is
  /// business-wide only for Owner and Administrator, so other roles must
  /// pick a project (`ReportService.ProfitLossAsync`).
  ReportLookupKind? requiredSubject(UserRole? role) => switch (this) {
    ReportFamily.projectStatement => ReportLookupKind.project,
    ReportFamily.vendorStatement => ReportLookupKind.vendor,
    ReportFamily.profitLoss when !hasFullReportAccess(role) =>
      ReportLookupKind.project,
    _ => null,
  };

  /// Case-insensitive match on the name, scope and filters text.
  bool matches(String search) {
    final needle = search.trim().toLowerCase();
    if (needle.isEmpty) return true;
    return '$label $scope $filtersText'.toLowerCase().contains(needle);
  }

  /// The families [role] can open, narrowed by [group] and [search].
  static List<ReportFamily> visible({
    required UserRole? role,
    ReportGroup? group,
    String search = '',
  }) => [
    for (final family in values)
      if (family.isVisibleTo(role) &&
          (group == null || family.groups.contains(group)) &&
          family.matches(search))
        family,
  ];
}
