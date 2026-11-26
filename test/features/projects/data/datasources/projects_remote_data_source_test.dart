import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:heavens_architecture/features/projects/data/models/project_request_model.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/projects_fixtures.dart';

void main() {
  late MockApiClient api;
  late ProjectsRemoteDataSourceImpl source;

  setUp(() {
    api = MockApiClient();
    source = ProjectsRemoteDataSourceImpl(api);
  });

  Map<String, dynamic> capturedQuery(String path) =>
      verify(
            () => api.get<Object?>(
              path,
              queryParameters: captureAny(named: 'queryParameters'),
            ),
          ).captured.single
          as Map<String, dynamic>;

  void stubGet(String path, Object? body) => when(
    () => api.get<Object?>(
      path,
      queryParameters: any(named: 'queryParameters'),
    ),
  ).thenAnswer((_) async => body);

  group('listProjects', () {
    test('sends paging, search and PascalCase filters', () async {
      stubGet('projects', pagedEnvelope([projectJson()]));

      final page = await source.listProjects(
        const ProjectListQuery(
          page: 2,
          search: 'Green',
          status: ProjectStatus.onHold,
          clientId: clientId,
        ),
      );

      expect(page.items.single.toEntity(), sampleProject());
      expect(capturedQuery('projects'), {
        'page': 2,
        'pageSize': 25,
        'search': 'Green',
        'clientId': clientId,
        'status': 'OnHold',
      });
    });

    test('throws ServerException for a malformed envelope', () async {
      stubGet('projects', {'data': 'nope'});

      expect(
        () => source.listProjects(const ProjectListQuery()),
        throwsA(isA<ServerException>()),
      );
    });
  });

  test('getProject reads projects/{id}', () async {
    when(
      () => api.get<Object?>('projects/$projectId'),
    ).thenAnswer((_) async => envelope(projectDetailJson()));

    final detail = await source.getProject(projectId);

    expect(detail.toEntity(), sampleDetail());
  });

  test('createProject posts ProjectRequest under the client', () async {
    when(
      () => api.post<Object?>(
        'clients/$clientId/projects',
        data: any(named: 'data'),
      ),
    ).thenAnswer((_) async => envelope(projectJson()));

    await source.createProject(clientId, ProjectRequestModel(sampleDraft()));

    final body =
        verify(
              () => api.post<Object?>(
                'clients/$clientId/projects',
                data: captureAny(named: 'data'),
              ),
            ).captured.single
            as Map<String, dynamic>;
    expect(body['name'], 'Greenfield Residence');
    expect(body['status'], 'Active');
  });

  test('updateProject puts to projects/{id}', () async {
    when(
      () => api.put<Object?>('projects/$projectId', data: any(named: 'data')),
    ).thenAnswer((_) async => envelope(projectJson()));

    final project = await source.updateProject(
      projectId,
      ProjectRequestModel(sampleDraft()),
    );

    expect(project.toEntity(), sampleProject());
  });

  test('reopenProject posts the trimmed reason', () async {
    when(
      () => api.post<Object?>(
        'projects/$projectId/reopen',
        data: any(named: 'data'),
      ),
    ).thenAnswer((_) async => envelope(projectJson()));

    await source.reopenProject(projectId, '  Client asked  ');

    verify(
      () => api.post<Object?>(
        'projects/$projectId/reopen',
        data: {'reason': 'Client asked'},
      ),
    ).called(1);
  });

  test('getLedger sends date-only from and to', () async {
    stubGet('projects/$projectId/ledger', envelope(ledgerJson()));

    await source.getLedger(
      projectId,
      from: DateTime.utc(2026),
      to: DateTime.utc(2026, 12, 31),
    );

    expect(capturedQuery('projects/$projectId/ledger'), {
      'from': '2026-01-01',
      'to': '2026-12-31',
    });
  });

  test('listBills filters material bills by project', () async {
    stubGet('material-bills', pagedEnvelope([billJson()]));

    final page = await source.listBills(projectId, page: 3);

    expect(page.items.single.toEntity().billNumber, 'MB-018');
    expect(capturedQuery('material-bills'), {
      'page': 3,
      'pageSize': 25,
      'projectId': projectId,
    });
  });

  test('listClients asks for the largest page with search', () async {
    stubGet('clients', pagedEnvelope([clientOptionJson()]));

    await source.listClients(search: 'North');

    expect(capturedQuery('clients'), {
      'page': 1,
      'pageSize': 200,
      'search': 'North',
    });
  });

  test('unwraps unpaged lists for quotations and settlements', () async {
    when(
      () => api.get<Object?>('projects/$projectId/quotations'),
    ).thenAnswer((_) async => envelope([quotationJson()]));
    when(
      () => api.get<Object?>('projects/$projectId/settlements'),
    ).thenAnswer((_) async => envelope([settlementJson()]));
    when(
      () => api.get<Object?>('projects/$projectId/settlement-preview'),
    ).thenAnswer((_) async => envelope(settlementJson(id: null)));

    expect(await source.listQuotations(projectId), hasLength(1));
    expect(await source.listSettlements(projectId), hasLength(1));
    expect(
      (await source.getSettlementPreview(projectId)).toEntity().id,
      isNull,
    );
  });

  test('assign posts the user id and unassign deletes it', () async {
    when(
      () => api.post<Object?>(
        'projects/$projectId/assignments',
        data: any(named: 'data'),
      ),
    ).thenAnswer((_) async => envelope(assignmentJson()));
    when(
      () => api.delete<Object?>('projects/$projectId/assignments/user-sup'),
    ).thenAnswer((_) async => null);

    final assignment = await source.assign(projectId, 'user-sup');
    await source.unassign(projectId, 'user-sup');

    expect(assignment.toEntity(), sampleAssignment());
    verify(
      () => api.post<Object?>(
        'projects/$projectId/assignments',
        data: {'userId': 'user-sup'},
      ),
    ).called(1);
    verify(
      () => api.delete<Object?>('projects/$projectId/assignments/user-sup'),
    ).called(1);
  });

  test('listMembers reads business/members', () async {
    when(
      () => api.get<Object?>('business/members'),
    ).thenAnswer((_) async => envelope([memberJson()]));

    final members = await source.listMembers();

    expect(members.single.toEntity(), sampleMember);
  });
}
