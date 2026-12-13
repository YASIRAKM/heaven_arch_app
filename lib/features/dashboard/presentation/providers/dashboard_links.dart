import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/reports_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dashboard_links.g.dart';

/// Reports repository as Dashboard sees it (`F15` composition root).
/// Bound in `lib/app/di/feature_bindings.dart`.
@riverpod
ReportsRepository? dashboardReportsRepository(Ref ref) => null;

/// Projects repository as Dashboard sees it (`F15` composition root).
/// Bound in `lib/app/di/feature_bindings.dart`.
@riverpod
ProjectsRepository? dashboardProjectsRepository(Ref ref) => null;
