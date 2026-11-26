import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/reopen_project.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectsRepository r;
  late ReopenProject useCase;

  setUp(() {
    r = MockProjectsRepository();
    useCase = ReopenProject(r);
  });

  test('returns the repository result unchanged', () async {
    final value = sampleProject();
    when(
      () => r.reopenProject(projectId: projectId, reason: 'Client asked'),
    ).thenAnswer((_) async => Right<Failure, Project>(value));

    expect(
      await useCase(
        const ReopenProjectParams(projectId: projectId, reason: 'Client asked'),
      ),
      Right<Failure, Project>(value),
    );
    verify(
      () => r.reopenProject(projectId: projectId, reason: 'Client asked'),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.reopenProject(projectId: projectId, reason: 'Client asked'),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(
        const ReopenProjectParams(projectId: projectId, reason: 'Client asked'),
      ),
      const Left<Failure, Project>(failure),
    );
  });
}
