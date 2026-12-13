import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';

part 'dashboard_snapshot.freezed.dart';

/// Combined summary state rendered by the Dashboard.
///
/// [report] is loaded only for Owner and Administrator roles (`GET /reports/dashboard`);
/// Site Supervisors and Viewers still receive [activeProjects] without calling a
/// restricted endpoint.
@freezed
abstract class DashboardSnapshot with _$DashboardSnapshot {
  const factory DashboardSnapshot({
    DashboardReport? report,
    @Default(<Project>[]) List<Project> activeProjects,
    @Default(0) int totalProjectsCount,
    @Default(false) bool canViewFinancialReport,
    String? reportWarning,
    String? projectsWarning,
  }) = _DashboardSnapshot;
}
