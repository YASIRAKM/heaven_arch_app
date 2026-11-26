import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/capture_detail_page.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/materials_page.dart';

/// Routes owned by the materials module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
/// The list keeps its view, status and state filters in the query
/// (`MaterialsQueryKeys`), so they survive a web refresh.
List<RouteBase> materialsRoutes() => [
  GoRoute(
    path: AppRoutes.materials,
    name: AppRoutes.materialsName,
    builder: (context, state) => MaterialsPage(uri: state.uri),
    routes: [
      GoRoute(
        path: AppRoutes.captureDetailSegment,
        name: AppRoutes.captureDetailName,
        builder: (context, state) => CaptureDetailPage(
          captureId: state.pathParameters[RouteParams.captureId]!,
          uri: state.uri,
        ),
      ),
    ],
  ),
];
