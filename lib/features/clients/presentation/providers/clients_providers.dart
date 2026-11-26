import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/clients/data/datasources/clients_remote_data_source.dart';
import 'package:heavens_architecture/features/clients/data/repositories/clients_repository_impl.dart';
import 'package:heavens_architecture/features/clients/domain/repositories/clients_repository.dart';
import 'package:heavens_architecture/features/clients/domain/usecases/create_client.dart';
import 'package:heavens_architecture/features/clients/domain/usecases/get_client.dart';
import 'package:heavens_architecture/features/clients/domain/usecases/get_clients.dart';
import 'package:heavens_architecture/features/clients/domain/usecases/remove_client.dart';
import 'package:heavens_architecture/features/clients/domain/usecases/update_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clients_providers.g.dart';

// Composition root of the Clients feature: the only place that names the
// concrete data classes. Everything else depends on the interfaces.
//
// A client's projects (list and create) are not wired here: they go through
// the Projects feature's use cases (`listProjectsProvider`,
// `createProjectProvider`), so one request mapper serves both modules.

@riverpod
ClientsRemoteDataSource clientsRemoteDataSource(Ref ref) =>
    ClientsRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
ClientsRepository clientsRepository(Ref ref) =>
    ClientsRepositoryImpl(remote: ref.watch(clientsRemoteDataSourceProvider));

@riverpod
GetClients getClients(Ref ref) =>
    GetClients(ref.watch(clientsRepositoryProvider));

@riverpod
GetClient getClient(Ref ref) => GetClient(ref.watch(clientsRepositoryProvider));

@riverpod
CreateClient createClient(Ref ref) =>
    CreateClient(ref.watch(clientsRepositoryProvider));

@riverpod
UpdateClient updateClient(Ref ref) =>
    UpdateClient(ref.watch(clientsRepositoryProvider));

@riverpod
RemoveClient removeClient(Ref ref) =>
    RemoveClient(ref.watch(clientsRepositoryProvider));
