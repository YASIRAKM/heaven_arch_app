import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/features/business_settings/presentation/pages/business_settings_page.dart';

/// Routes owned by the business settings feature.
///
/// The path and name are passed in by `app_router.dart` from `AppRoutes`, so
/// no path string lives outside `routes.dart` (the integration step adds
/// `AppRoutes.businessSettings` and `AppRoutes.businessSettingsName`).
/// Mounted at the top level beside the account routes, outside the four
/// destinations, and reached from the account menu.
List<RouteBase> businessSettingsRoutes({
  required String path,
  required String name,
}) => [
  GoRoute(
    path: path,
    name: name,
    builder: (context, state) => const BusinessSettingsPage(),
  ),
];
