import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/data/models/project_access_model.dart';
import 'package:heavens_architecture/features/projects/data/repositories/project_access_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectsRemoteDataSource remote;
  late ProjectAccessRepositoryImpl repository;

  setUp(() {
    remote = MockProjectsRemoteDataSource();
    repository = ProjectAccessRepositoryImpl(remote);
  });

  test('listAssignments maps models to entities', () async {
    when(() => remote.listAssignments(projectId)).thenAnswer(
      (_) async => [ProjectAssignmentModel.fromJson(assignmentJson())],
    );

    final result = await repository.listAssignments(projectId);

    expect(result.getRight().toNullable(), [sampleAssignment()]);
  });

  test('assignMember maps DUPLICATE_RECORD to ConflictFailure', () async {
    when(() => remote.assign(projectId, 'user-sup')).thenThrow(
      const ServerException(
        'This member is already assigned to the project.',
        statusCode: 409,
        code: 'DUPLICATE_RECORD',
      ),
    );

    final result = await repository.assignMember(
      projectId: projectId,
      userId: 'user-sup',
    );

    final failure = result.getLeft().toNullable();
    expect(failure, isA<ConflictFailure>());
    expect((failure! as ConflictFailure).code, 'DUPLICATE_RECORD');
  });

  test('unassignMember returns unit on success', () async {
    when(
      () => remote.unassign(projectId, 'user-sup'),
    ).thenAnswer((_) async {});

    expect(
      await repository.unassignMember(projectId: projectId, userId: 'user-sup'),
      const Right<Failure, Unit>(unit),
    );
  });

  test('listMembers maps network errors to NetworkFailure', () async {
    when(remote.listMembers).thenThrow(const NetworkException('offline'));

    final result = await repository.listMembers();

    expect(result.getLeft().toNullable(), isA<NetworkFailure>());
  });

  test('listMembers returns members', () async {
    when(remote.listMembers).thenAnswer(
      (_) async => [BusinessMemberModel.fromJson(memberJson())],
    );

    expect(
      (await repository.listMembers()).getRight().toNullable(),
      [sampleMember],
    );
  });
}
