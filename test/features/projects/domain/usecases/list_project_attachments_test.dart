import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_project_attachments.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/project_files_fixtures.dart';
import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectAttachmentsRepository repository;
  late ListProjectAttachments useCase;

  setUp(() {
    repository = MockProjectAttachmentsRepository();
    useCase = ListProjectAttachments(repository);
  });

  test('returns the repository list unchanged', () async {
    final expected = Right<Failure, List<ProjectAttachment>>([
      sampleAttachment(),
    ]);
    when(
      () => repository.listAttachments(projectId),
    ).thenAnswer((_) async => expected);

    expect(await useCase(projectId), expected);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Left<Failure, List<ProjectAttachment>>(
      Failure.notFound(message: 'Project not found.'),
    );
    when(
      () => repository.listAttachments(projectId),
    ).thenAnswer((_) async => failure);

    expect(await useCase(projectId), failure);
  });
}
