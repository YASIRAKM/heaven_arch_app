import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/update_project.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectsRepository r;
  late UpdateProject useCase;

  setUp(() {
    r = MockProjectsRepository();
    useCase = UpdateProject(r);
  });

  test('returns the repository result unchanged', () async {
    final value = sampleProject();
    when(
      () => r.updateProject(projectId: projectId, draft: sampleDraft()),
    ).thenAnswer((_) async => Right<Failure, Project>(value));

    expect(
      await useCase(
        UpdateProjectParams(projectId: projectId, draft: sampleDraft()),
      ),
      Right<Failure, Project>(value),
    );
    verify(
      () => r.updateProject(projectId: projectId, draft: sampleDraft()),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.updateProject(projectId: projectId, draft: sampleDraft()),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(
        UpdateProjectParams(projectId: projectId, draft: sampleDraft()),
      ),
      const Left<Failure, Project>(failure),
    );
  });
}
