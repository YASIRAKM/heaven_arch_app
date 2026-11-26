import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/features/files/presentation/pages/file_viewer_page.dart';

/// Routes owned by the files feature.
///
/// The path, name and path-parameter key are passed in by `app_router.dart`
/// from `AppRoutes` and `RouteParams`, so no path string lives outside
/// `routes.dart` (the integration step adds `AppRoutes.fileViewer`
/// = `/files/:fileId`, `AppRoutes.fileViewerName` and `RouteParams.fileId`).
/// Mounted at the top level, outside the four destinations, because any
/// module's attachment can link to it.
List<RouteBase> filesRoutes({
  required String path,
  required String name,
  required String fileIdParam,
}) => [
  GoRoute(
    path: path,
    name: name,
    builder: (context, state) =>
        FileViewerPage(fileId: state.pathParameters[fileIdParam] ?? ''),
  ),
];
