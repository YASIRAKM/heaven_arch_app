import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/clients/presentation/models/clients_list_args.dart';
import 'package:heavens_architecture/features/clients/presentation/pages/client_profile_page.dart';
import 'package:heavens_architecture/features/clients/presentation/pages/clients_page.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// Routes owned by the clients module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
List<RouteBase> clientsRoutes() => [
  GoRoute(
    path: AppRoutes.clients,
    name: AppRoutes.clientsName,
    builder: (context, state) => ClientsPage(
      args: ClientsListArgs.fromQuery(state.uri.queryParameters),
    ),
    routes: [
      GoRoute(
        path: AppRoutes.clientProfileSegment,
        name: AppRoutes.clientProfileName,
        builder: (context, state) => ClientProfilePage(
          clientId: state.pathParameters[RouteParams.clientId]!,
          returnContext: ReturnContext.fromUri(state.uri),
        ),
      ),
    ],
  ),
];
