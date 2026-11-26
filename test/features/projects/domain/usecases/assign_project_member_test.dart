import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/assign_project_member.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/project_member_params.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectAccessRepository r;
  late AssignProjectMember useCase;

  setUp(() {
    r = MockProjectAccessRepository();
    useCase = AssignProjectMember(r);
  });

  test('returns the repository result unchanged', () async {
    final value = sampleAssignment();
    when(
      () => r.assignMember(projectId: projectId, userId: 'user-view'),
    ).thenAnswer((_) async => Right<Failure, ProjectAssignment>(value));

    expect(
      await useCase(
        const ProjectMemberParams(projectId: projectId, userId: 'user-view'),
      ),
      Right<Failure, ProjectAssignment>(value),
    );
    verify(
      () => r.assignMember(projectId: projectId, userId: 'user-view'),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.assignMember(projectId: projectId, userId: 'user-view'),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(
        const ProjectMemberParams(projectId: projectId, userId: 'user-view'),
      ),
      const Left<Failure, ProjectAssignment>(failure),
    );
  });
}
