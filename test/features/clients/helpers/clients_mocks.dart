import 'package:heavens_architecture/features/clients/data/datasources/clients_remote_data_source.dart';
import 'package:heavens_architecture/features/clients/data/models/client_request_model.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_input.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';
import 'package:heavens_architecture/features/clients/domain/repositories/clients_repository.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';
import 'package:mocktail/mocktail.dart';

import '../fixtures/clients_fixtures.dart';

class MockClientsRepository extends Mock implements ClientsRepository {}

class MockClientsRemoteDataSource extends Mock
    implements ClientsRemoteDataSource {}

/// The Projects domain contract that a client's projects go through.
class MockProjectsRepository extends Mock implements ProjectsRepository {}

/// Fallbacks for `any()` on the feature's parameter types.
void registerClientsFallbacks() {
  registerFallbackValue(const ClientsQuery());
  registerFallbackValue(const ClientInput(name: 'fallback'));
  registerFallbackValue(const ClientRequestModel(name: 'fallback'));
  registerFallbackValue(const ProjectListQuery());
  registerFallbackValue(sampleProjectDraft);
}
