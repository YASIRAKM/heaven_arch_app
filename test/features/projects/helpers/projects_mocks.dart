import 'package:heavens_architecture/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_access_repository.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_attachments_repository.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_workspace_repository.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockProjectsRepository extends Mock implements ProjectsRepository {}

class MockProjectWorkspaceRepository extends Mock
    implements ProjectWorkspaceRepository {}

class MockProjectAccessRepository extends Mock
    implements ProjectAccessRepository {}

class MockProjectAttachmentsRepository extends Mock
    implements ProjectAttachmentsRepository {}

class MockProjectsRemoteDataSource extends Mock
    implements ProjectsRemoteDataSource {}
