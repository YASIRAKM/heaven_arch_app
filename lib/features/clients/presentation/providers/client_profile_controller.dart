import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_providers.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_retry.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/projects_module_link.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'client_profile_controller.g.dart';

/// The client shown on `/clients/:clientId`.
@Riverpod(retry: noAutoRetry)
class ClientProfileController extends _$ClientProfileController {
  @override
  Future<Client> build(String clientId) async {
    ref.watch(ledgerRevisionProvider);
    final result = await ref.watch(getClientProvider).call(clientId);
    return valueOrThrow(result);
  }
}

/// The owned-projects page number on a client profile. Kept apart from the
/// list so changing page keeps the old rows visible while the next loads.
@riverpod
class ClientProjectsPage extends _$ClientProjectsPage {
  @override
  int build(String clientId) => 1;

  void set(int page) => state = page < 1 ? 1 : page;
}

/// One page of the projects a client owns, through the Projects feature's
/// `ListProjects` filtered by owner (`GET /projects?clientId=`). The server's
/// `ListForClientAsync` runs the same query; it only adds a 404 for a missing
/// client, which the profile itself already reports.
@Riverpod(retry: noAutoRetry)
class ClientProjectsController extends _$ClientProjectsController {
  @override
  Future<Paged<Project>> build(String clientId) async {
    ref.watch(ledgerRevisionProvider);
    final page = ref.watch(clientProjectsPageProvider(clientId));
    final result = await ref
        .watch(clientProjectsListerProvider)
        .call(ProjectListQuery(clientId: clientId, page: page));
    return valueOrThrow(result);
  }
}
