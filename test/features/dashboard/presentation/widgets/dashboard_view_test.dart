import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/app/router/app_navigation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/dashboard/domain/entities/dashboard_snapshot.dart';
import 'package:heavens_architecture/features/dashboard/presentation/widgets/dashboard_view.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';

List<DashboardQuickGroup> _quickGroups() => [
  for (final section in AppNavigation.allSectionsFor(
    UserRole.owner,
    includeHome: false,
  ))
    DashboardQuickGroup(
      title: section.heading,
      items: [
        for (final item in section.items)
          DashboardQuickItem(
            label: item.label,
            subtitle: item.description,
            path: item.path,
            icon: item.icon,
          ),
      ],
    ),
];

DashboardSnapshot _sampleSnapshot() => DashboardSnapshot(
  canViewFinancialReport: true,
  totalProjectsCount: 1,
  report: DashboardReport(
    meta: ReportMeta(
      from: DateTime.utc(2026, 12),
      to: DateTime.utc(2026, 12, 6),
      timeZoneId: 'Asia/Kolkata',
      currency: 'INR',
      filters: const {},
      includes: const [],
      generatedAtUtc: DateTime.utc(2026, 12, 6),
    ),
    activeProjects: 3,
    closedProjects: 1,
    approvedQuotationValue: Decimal.fromInt(1200000),
    clientAdvancesReceived: Decimal.fromInt(400000),
    materialCostNet: Decimal.fromInt(200000),
    laborPaid: Decimal.fromInt(80000),
    siteExpenses: Decimal.fromInt(10000),
    overheadExpenses: Decimal.fromInt(5000),
    assetPurchases: Decimal.zero,
    vehicleIncome: Decimal.zero,
    vehicleExpenses: Decimal.zero,
    cashInflows: Decimal.fromInt(400000),
    cashOutflows: Decimal.fromInt(295000),
    cashClosingBalance: Decimal.fromInt(105000),
    vendorPayablesOutstanding: Decimal.fromInt(42000),
    payrollPending: Decimal.fromInt(18000),
    capturesAwaitingReview: 3,
    billsAwaitingPosting: 2,
    profitLoss: Decimal.fromInt(105000),
    recentActivity: [
      ReportActivity(
        atUtc: DateTime.utc(2026, 12, 6, 8),
        action: 'Quotation approved',
        entityType: 'Quotation',
        entityId: 'q-1',
      ),
    ],
  ),
  activeProjects: [
    Project(
      id: 'proj-9',
      clientId: 'cli-1',
      clientName: 'Asha Homes',
      name: 'Sunset Residency',
      category: ProjectCategory.newBuilding,
      groundFloorSqft: Decimal.fromInt(1500),
      firstFloorSqft: Decimal.fromInt(1000),
      totalSqft: Decimal.fromInt(2500),
      totalSqftOverridden: false,
      status: ProjectStatus.active,
      isArchived: false,
      createdAtUtc: DateTime.utc(2026, 11),
      updatedAtUtc: DateTime.utc(2026, 12, 5),
    ),
  ],
);

Widget _buildTestDashboard({
  ValueChanged<String>? onNavigate,
  ValueChanged<String>? onOpenProjectWorkspace,
}) => Scaffold(
  body: DashboardView(
    roleLabel: 'Owner',
    snapshot: _sampleSnapshot(),
    isLoading: false,
    errorMessage: null,
    quickGroups: _quickGroups(),
    onRefresh: () {},
    onNavigate: onNavigate ?? (_) {},
    onOpenWorkspace: () {},
    onOpenAllFeatures: () {},
    onOpenProjectWorkspace: onOpenProjectWorkspace ?? (_) {},
    materialsPath: AppRoutes.materials,
    billsPath: AppRoutes.bills,
    payrollPath: AppRoutes.payroll,
    reportsPath: AppRoutes.reports,
  ),
);

void main() {
  testLayoutMatrix('DashboardView', _buildTestDashboard);

  testWidgets(
    'navigates from quick feature tile, attention chip, and project',
    (
      tester,
    ) async {
      final navigated = <String>[];
      final openedProjects = <String>[];

      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpApp(
        _buildTestDashboard(
          onNavigate: navigated.add,
          onOpenProjectWorkspace: openedProjects.add,
        ),
      );

      final billsChip = find.text('Bills to post: 2');
      await tester.ensureVisible(billsChip);
      await tester.tap(billsChip);
      expect(navigated, contains(AppRoutes.bills));

      final payrollTile = find.text('Payroll');
      await tester.ensureVisible(payrollTile);
      await tester.tap(payrollTile);
      expect(navigated, contains(AppRoutes.payroll));

      final projectRow = find.text('Sunset Residency');
      await tester.ensureVisible(projectRow);
      await tester.tap(projectRow);
      expect(openedProjects, ['proj-9']);
    },
  );
}
