import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/dashboard/domain/entities/dashboard_snapshot.dart';
import 'package:heavens_architecture/features/dashboard/presentation/providers/dashboard_links.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dashboard_controller.g.dart';

/// Loads live KPIs (`ReportsRepository.dashboard` for Owner/Administrator) and
/// active projects (`ProjectsRepository.listProjects`) for the Dashboard.
@Riverpod(retry: noAutoRetry)
class DashboardController extends _$DashboardController {
  @override
  Future<DashboardSnapshot> build() async {
    ref
      ..watch(ledgerRevisionProvider)
      ..watch(dataRevisionProvider(DataTopic.projects));

    final role = ref.watch(currentUserRoleProvider);
    final canViewFinancialReport =
        role == UserRole.owner || role == UserRole.administrator;

    final reportsRepo = ref.watch(dashboardReportsRepositoryProvider);
    final projectsRepo = ref.watch(dashboardProjectsRepositoryProvider);

    final reportFuture = canViewFinancialReport && reportsRepo != null
        ? reportsRepo.dashboard(const ReportQuery())
        : Future<Either<Failure, DashboardReport>?>.value();
    final projectsFuture = projectsRepo != null
        ? projectsRepo.listProjects(const ProjectListQuery(pageSize: 6))
        : Future<Either<Failure, Paged<Project>>?>.value();

    final reportResult = await reportFuture;
    final projectsResult = await projectsFuture;

    DashboardReport? report;
    Failure? reportFailure;
    String? reportWarning;
    if (reportResult != null) {
      reportResult.fold(
        (failure) {
          reportFailure = failure;
          reportWarning = failureMessage(failure);
        },
        (data) => report = data,
      );
    }

    var projects = const <Project>[];
    var totalProjects = 0;
    Failure? projectsFailure;
    String? projectsWarning;
    if (projectsResult != null) {
      projectsResult.fold(
        (failure) {
          projectsFailure = failure;
          projectsWarning = failureMessage(failure);
        },
        (page) {
          projects = page.items;
          totalProjects = page.totalCount;
        },
      );
    }

    // If every available source failed, surface the error as AsyncError while
    // keeping partial degradation smooth when only one endpoint fails.
    final expectedReport = canViewFinancialReport && reportsRepo != null;
    final expectedProjects = projectsRepo != null;
    if ((!expectedReport || reportFailure != null) &&
        (!expectedProjects || projectsFailure != null) &&
        (reportFailure != null || projectsFailure != null)) {
      Error.throwWithStackTrace(
        reportFailure ?? projectsFailure!,
        StackTrace.current,
      );
    }

    return DashboardSnapshot(
      report: report,
      activeProjects: projects,
      totalProjectsCount: totalProjects,
      canViewFinancialReport: canViewFinancialReport,
      reportWarning: reportWarning,
      projectsWarning: projectsWarning,
    );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}
