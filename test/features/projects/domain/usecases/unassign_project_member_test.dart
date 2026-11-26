import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/project_member_params.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/unassign_project_member.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectAccessRepository r;
  late UnassignProjectMember useCase;

  setUp(() {
    r = MockProjectAccessRepository();
    useCase = UnassignProjectMember(r);
  });

  test('returns the repository result unchanged', () async {
    const value = unit;
    when(
      () => r.unassignMember(projectId: projectId, userId: 'user-view'),
    ).thenAnswer((_) async => const Right<Failure, Unit>(value));

    expect(
      await useCase(
        const ProjectMemberParams(projectId: projectId, userId: 'user-view'),
      ),
      const Right<Failure, Unit>(value),
    );
    verify(
      () => r.unassignMember(projectId: projectId, userId: 'user-view'),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.unassignMember(projectId: projectId, userId: 'user-view'),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(
        const ProjectMemberParams(projectId: projectId, userId: 'user-view'),
      ),
      const Left<Failure, Unit>(failure),
    );
  });
}
