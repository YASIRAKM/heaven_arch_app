import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/features/audit/presentation/models/audit_filter.dart';
import 'package:heavens_architecture/features/audit/presentation/pages/audit_log_page.dart';

/// Routes owned by the audit feature.
///
/// The path and name are passed in by `app_router.dart` from `AppRoutes`, so
/// no path string lives outside `routes.dart` (the integration step adds
/// `AppRoutes.auditLog` and `AppRoutes.auditLogName`). Mounted at the top
/// level beside the account routes, outside the four destinations.
///
/// Query parameters: `entityType`, `entityId`, `action`, `from`, `to`
/// (`yyyy-MM-dd`) and `page` (`AuditQueryKeys`).
List<RouteBase> auditRoutes({required String path, required String name}) => [
  GoRoute(
    path: path,
    name: name,
    builder: (context, state) =>
        AuditLogPage(filter: AuditFilter.fromQuery(state.uri.queryParameters)),
  ),
];
