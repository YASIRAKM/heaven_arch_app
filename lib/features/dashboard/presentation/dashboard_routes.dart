import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/dashboard/presentation/pages/dashboard_page.dart';

/// Route definitions for the `dashboard` feature.
List<RouteBase> dashboardRoutes() => [
  GoRoute(
    path: AppRoutes.dashboard,
    name: AppRoutes.dashboardName,
    builder: (_, _) => const DashboardPage(),
  ),
];
