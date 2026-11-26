import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/vendors/presentation/pages/vendor_detail_page.dart';
import 'package:heavens_architecture/features/vendors/presentation/pages/vendor_directory_page.dart';

/// Routes owned by the vendors module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
List<RouteBase> vendorsRoutes() => [
  GoRoute(
    path: AppRoutes.vendors,
    name: AppRoutes.vendorsName,
    builder: (context, state) => VendorDirectoryPage(
      filter: VendorDirectoryPage.filterFrom(state.uri),
    ),
    routes: [
      GoRoute(
        path: AppRoutes.vendorDetailSegment,
        name: AppRoutes.vendorDetailName,
        builder: (context, state) => VendorDetailPage(
          vendorId: state.pathParameters[RouteParams.vendorId]!,
          uri: state.uri,
        ),
      ),
    ],
  ),
];
