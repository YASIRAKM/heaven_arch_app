import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_input.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';

/// The Clients API (`/clients`). A client's projects are read and created
/// through the Projects domain (`ProjectsRepository`), which owns `ProjectDto`.
abstract interface class ClientsRepository {
  FutureEither<Paged<Client>> getClients(ClientsQuery query);

  FutureEither<Client> getClient(String clientId);

  FutureEither<Client> createClient(ClientInput input);

  FutureEither<Client> updateClient(String clientId, ClientInput input);

  /// Deletes a client with no project history, archives one that has any.
  FutureEither<ClientRemoval> removeClient(String clientId);
}
