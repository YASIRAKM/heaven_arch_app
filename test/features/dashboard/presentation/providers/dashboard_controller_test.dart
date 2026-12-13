import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/dashboard/presentation/providers/dashboard_controller.dart';
import 'package:heavens_architecture/features/dashboard/presentation/providers/dashboard_links.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/reports_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockReportsRepository extends Mock implements ReportsRepository {}

class _MockProjectsRepository extends Mock implements ProjectsRepository {}

DashboardReport _sampleReport() => DashboardReport(
  meta: ReportMeta(
    from: DateTime.utc(2026, 12),
    to: DateTime.utc(2026, 12, 6),
    timeZoneId: 'Asia/Kolkata',
    currency: 'INR',
    filters: const {},
    includes: const ['Posted bills'],
    generatedAtUtc: DateTime.utc(2026, 12, 6, 10),
  ),
  activeProjects: 3,
  closedProjects: 1,
  approvedQuotationValue: Decimal.fromInt(2500000),
  clientAdvancesReceived: Decimal.fromInt(800000),
  materialCostNet: Decimal.fromInt(420000),
  laborPaid: Decimal.fromInt(180000),
  siteExpenses: Decimal.fromInt(30000),
  overheadExpenses: Decimal.fromInt(15000),
  assetPurchases: Decimal.fromInt(20000),
  vehicleIncome: Decimal.fromInt(10000),
  vehicleExpenses: Decimal.fromInt(5000),
  cashInflows: Decimal.fromInt(810000),
  cashOutflows: Decimal.fromInt(670000),
  cashClosingBalance: Decimal.fromInt(140000),
  vendorPayablesOutstanding: Decimal.fromInt(95000),
  payrollPending: Decimal.fromInt(25000),
  capturesAwaitingReview: 2,
  billsAwaitingPosting: 4,
  profitLoss: Decimal.fromInt(145000),
  recentActivity: [
    ReportActivity(
      atUtc: DateTime.utc(2026, 12, 6, 9, 30),
      action: 'Bill posted',
      entityType: 'MaterialBill',
      entityId: 'b-1',
    ),
  ],
);

Project _sampleProject() => Project(
  id: 'p-1',
  clientId: 'c-1',
  clientName: 'Asha Homes',
  name: 'Villa Meridian',
  category: ProjectCategory.newBuilding,
  groundFloorSqft: Decimal.fromInt(1800),
  firstFloorSqft: Decimal.fromInt(1200),
  totalSqft: Decimal.fromInt(3000),
  totalSqftOverridden: false,
  status: ProjectStatus.active,
  isArchived: false,
  createdAtUtc: DateTime.utc(2026, 11),
  updatedAtUtc: DateTime.utc(2026, 12, 5),
);

void main() {
  setUpAll(() {
    registerFallbackValue(const ReportQuery());
    registerFallbackValue(const ProjectListQuery());
  });

  late _MockReportsRepository reportsRepo;
  late _MockProjectsRepository projectsRepo;

  setUp(() {
    reportsRepo = _MockReportsRepository();
    projectsRepo = _MockProjectsRepository();
  });

  ProviderContainer createContainer({required UserRole role}) {
    final container = ProviderContainer.test(
      overrides: [
        dashboardReportsRepositoryProvider.overrideWithValue(reportsRepo),
        dashboardProjectsRepositoryProvider.overrideWithValue(projectsRepo),
      ],
    );
    container.read(currentUserRoleProvider.notifier).update(role);
    return container;
  }

  test('loads report and projects for Owner', () async {
    when(() => reportsRepo.dashboard(any())).thenAnswer(
      (_) async => Right(_sampleReport()),
    );
    when(() => projectsRepo.listProjects(any())).thenAnswer(
      (_) async => Right(
        Paged(
          items: [_sampleProject()],
          page: 1,
          pageSize: 6,
          totalCount: 1,
          totalPages: 1,
        ),
      ),
    );

    final container = createContainer(role: UserRole.owner);
    final snapshot = await container.read(dashboardControllerProvider.future);

    expect(snapshot.canViewFinancialReport, isTrue);
    expect(snapshot.report?.activeProjects, 3);
    expect(snapshot.activeProjects.single.id, 'p-1');
    expect(snapshot.reportWarning, isNull);
    verify(() => reportsRepo.dashboard(any())).called(1);
    verify(() => projectsRepo.listProjects(any())).called(1);
  });

  test('skips financial dashboard endpoint for SiteSupervisor', () async {
    when(() => projectsRepo.listProjects(any())).thenAnswer(
      (_) async => Right(
        Paged(
          items: [_sampleProject()],
          page: 1,
          pageSize: 6,
          totalCount: 1,
          totalPages: 1,
        ),
      ),
    );

    final container = createContainer(role: UserRole.siteSupervisor);
    final snapshot = await container.read(dashboardControllerProvider.future);

    expect(snapshot.canViewFinancialReport, isFalse);
    expect(snapshot.report, isNull);
    expect(snapshot.activeProjects.single.name, 'Villa Meridian');
    verifyNever(() => reportsRepo.dashboard(any()));
  });

  test('degrades gracefully when report fails but projects succeed', () async {
    when(() => reportsRepo.dashboard(any())).thenAnswer(
      (_) async => const Left(NetworkFailure(message: 'No internet')),
    );
    when(() => projectsRepo.listProjects(any())).thenAnswer(
      (_) async => Right(
        Paged(
          items: [_sampleProject()],
          page: 1,
          pageSize: 6,
          totalCount: 1,
          totalPages: 1,
        ),
      ),
    );

    final container = createContainer(role: UserRole.owner);
    final snapshot = await container.read(dashboardControllerProvider.future);

    expect(snapshot.report, isNull);
    expect(snapshot.reportWarning, isNotNull);
    expect(snapshot.activeProjects, hasLength(1));
  });

  test('reloads when ledgerRevision bumps', () async {
    when(() => reportsRepo.dashboard(any())).thenAnswer(
      (_) async => Right(_sampleReport()),
    );
    when(() => projectsRepo.listProjects(any())).thenAnswer(
      (_) async => Right(Paged.empty()),
    );

    final container = createContainer(role: UserRole.administrator);
    await container.read(dashboardControllerProvider.future);
    container.read(ledgerRevisionProvider.notifier).bump();
    await container.read(dashboardControllerProvider.future);

    verify(() => reportsRepo.dashboard(any())).called(2);
  });
}
