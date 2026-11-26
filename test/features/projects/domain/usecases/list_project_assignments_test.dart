import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_project_assignments.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectAccessRepository r;
  late ListProjectAssignments useCase;

  setUp(() {
    r = MockProjectAccessRepository();
    useCase = ListProjectAssignments(r);
  });

  test('returns the repository result unchanged', () async {
    final value = [sampleAssignment()];
    when(
      () => r.listAssignments(projectId),
    ).thenAnswer((_) async => Right<Failure, List<ProjectAssignment>>(value));

    expect(
      await useCase(projectId),
      Right<Failure, List<ProjectAssignment>>(value),
    );
    verify(() => r.listAssignments(projectId)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.listAssignments(projectId),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(projectId),
      const Left<Failure, List<ProjectAssignment>>(failure),
    );
  });
}
