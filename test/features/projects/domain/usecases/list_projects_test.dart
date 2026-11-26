import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_projects.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectsRepository r;
  late ListProjects useCase;

  setUp(() {
    r = MockProjectsRepository();
    useCase = ListProjects(r);
  });

  test('returns the repository result unchanged', () async {
    final value = onePage([sampleProject()]);
    when(
      () => r.listProjects(const ProjectListQuery(search: 'Green')),
    ).thenAnswer((_) async => Right<Failure, Paged<Project>>(value));

    expect(
      await useCase(const ProjectListQuery(search: 'Green')),
      Right<Failure, Paged<Project>>(value),
    );
    verify(
      () => r.listProjects(const ProjectListQuery(search: 'Green')),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.listProjects(const ProjectListQuery(search: 'Green')),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(const ProjectListQuery(search: 'Green')),
      const Left<Failure, Paged<Project>>(failure),
    );
  });
}
