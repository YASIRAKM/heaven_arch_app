import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/data/models/project_access_model.dart';
import 'package:heavens_architecture/features/projects/data/models/project_detail_model.dart';
import 'package:heavens_architecture/features/projects/data/models/project_model.dart';
import 'package:heavens_architecture/features/projects/data/models/project_request_model.dart';
import 'package:heavens_architecture/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectsRemoteDataSource remote;
  late ProjectsRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(const ProjectListQuery());
    registerFallbackValue(ProjectRequestModel(sampleDraft()));
  });

  setUp(() {
    remote = MockProjectsRemoteDataSource();
    repository = ProjectsRepositoryImpl(remote);
  });

  test('listProjects maps the page to entities', () async {
    when(() => remote.listProjects(any())).thenAnswer(
      (_) async => onePage([ProjectModel.fromJson(projectJson())]),
    );

    final result = await repository.listProjects(const ProjectListQuery());

    expect(result.getRight().toNullable()!.items.single, sampleProject());
  });

  test('getProject returns the detail', () async {
    when(() => remote.getProject(projectId)).thenAnswer(
      (_) async => ProjectDetailModel.fromJson(projectDetailJson()),
    );

    expect(
      await repository.getProject(projectId),
      Right<Failure, ProjectDetail>(sampleDetail()),
    );
  });

  test('getProject maps NOT_FOUND to NotFoundFailure', () async {
    when(() => remote.getProject(projectId)).thenThrow(
      const ServerException(
        'Project not found.',
        statusCode: 404,
        code: 'NOT_FOUND',
      ),
    );

    final result = await repository.getProject(projectId);

    expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
  });

  test(
    'createProject maps an archived client to InvalidStateFailure',
    () async {
      when(() => remote.createProject(clientId, any())).thenThrow(
        const ServerException(
          'Projects cannot be added to an archived client.',
          statusCode: 409,
          code: 'INVALID_STATE',
        ),
      );

      final result = await repository.createProject(
        clientId: clientId,
        draft: sampleDraft(),
      );

      expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    },
  );

  test('updateProject keeps validation fields', () async {
    when(() => remote.updateProject(projectId, any())).thenThrow(
      const ServerException(
        'One or more fields are invalid.',
        statusCode: 400,
        code: 'VALIDATION_ERROR',
        fields: {
          'name': ["'Name' must not be empty."],
        },
      ),
    );

    final failure = (await repository.updateProject(
      projectId: projectId,
      draft: sampleDraft(),
    )).getLeft().toNullable();

    expect(failure, isA<ValidationFailure>());
    expect((failure! as ValidationFailure).fields.keys, ['name']);
  });

  test('updateProject maps PROJECT_CLOSED to InvalidStateFailure', () async {
    when(() => remote.updateProject(projectId, any())).thenThrow(
      const ServerException(
        'Project is closed.',
        statusCode: 409,
        code: 'PROJECT_CLOSED',
      ),
    );

    final failure = (await repository.updateProject(
      projectId: projectId,
      draft: sampleDraft(),
    )).getLeft().toNullable();

    expect(failure, isA<InvalidStateFailure>());
  });

  test('reopenProject maps FORBIDDEN to ForbiddenFailure', () async {
    when(() => remote.reopenProject(projectId, 'why')).thenThrow(
      const ServerException('Owner only.', statusCode: 403, code: 'FORBIDDEN'),
    );

    final result = await repository.reopenProject(
      projectId: projectId,
      reason: 'why',
    );

    expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
  });

  test('listClientOptions maps network errors to NetworkFailure', () async {
    when(
      () => remote.listClients(search: any(named: 'search')),
    ).thenThrow(const NetworkException('offline'));

    final result = await repository.listClientOptions();

    expect(result.getLeft().toNullable(), isA<NetworkFailure>());
  });

  test('listClientOptions maps clients to options', () async {
    when(() => remote.listClients(search: 'North')).thenAnswer(
      (_) async => onePage([ClientOptionModel.fromJson(clientOptionJson())]),
    );

    final result = await repository.listClientOptions(search: 'North');

    expect(result.getRight().toNullable()!.items, [sampleClientOption]);
  });
}
