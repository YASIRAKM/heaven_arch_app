import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/get_project.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectsRepository r;
  late GetProject useCase;

  setUp(() {
    r = MockProjectsRepository();
    useCase = GetProject(r);
  });

  test('returns the repository result unchanged', () async {
    final value = sampleDetail();
    when(
      () => r.getProject(projectId),
    ).thenAnswer((_) async => Right<Failure, ProjectDetail>(value));

    expect(await useCase(projectId), Right<Failure, ProjectDetail>(value));
    verify(() => r.getProject(projectId)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.getProject(projectId),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(projectId),
      const Left<Failure, ProjectDetail>(failure),
    );
  });
}
