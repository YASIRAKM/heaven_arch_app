import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';
import 'package:heavens_architecture/features/clients/presentation/models/clients_list_args.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_providers.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_retry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clients_list_controller.g.dart';

/// One page of the client directory for the filter, search and page in the
/// URL. A new URL is a new instance, so the args are the list state.
@Riverpod(retry: noAutoRetry)
class ClientsListController extends _$ClientsListController {
  @override
  Future<Paged<Client>> build(ClientsListArgs args) async {
    ref
      ..watch(ledgerRevisionProvider)
      ..watch(dataRevisionProvider(DataTopic.clients));
    final result = await ref.watch(getClientsProvider).call(args.toQuery());
    return valueOrThrow(result);
  }
}

/// Count of non-archived clients the member can see, for the "Active
/// clients" metric. Asks for a one-row page and reads `totalCount`.
@Riverpod(retry: noAutoRetry)
class ActiveClientCountController extends _$ActiveClientCountController {
  @override
  Future<int> build() async {
    ref
      ..watch(ledgerRevisionProvider)
      ..watch(dataRevisionProvider(DataTopic.clients));
    final result = await ref
        .watch(getClientsProvider)
        .call(const ClientsQuery(page: PageRequest(pageSize: 1)));
    return valueOrThrow(result).totalCount;
  }
}
