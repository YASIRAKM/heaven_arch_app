import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_attachment_upload.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/add_project_attachments.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/project_files_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectAttachmentsRepository repository;
  late AddProjectAttachments useCase;

  setUpAll(() => registerFallbackValue(sampleUpload()));

  setUp(() {
    repository = MockProjectAttachmentsRepository();
    useCase = AddProjectAttachments(repository);
  });

  ProjectAttachmentUpload sent() =>
      verify(() => repository.addAttachments(captureAny())).captured.single
          as ProjectAttachmentUpload;

  test('sends the trimmed title and returns the repository result', () async {
    final expected = Right<Failure, List<ProjectAttachment>>([
      sampleAttachment(),
    ]);
    when(
      () => repository.addAttachments(any()),
    ).thenAnswer((_) async => expected);

    final result = await useCase(sampleUpload());

    expect(result, expected);
    expect(sent().title, 'Ground floor v3');
  });

  test('sends no title when it is blank', () async {
    when(
      () => repository.addAttachments(any()),
    ).thenAnswer(
      (_) async => const Right<Failure, List<ProjectAttachment>>([]),
    );

    await useCase(sampleUpload(title: '   '));

    expect(sent().title, isNull);
  });

  test('rejects an upload with no files without calling the API', () async {
    final result = await useCase(sampleUpload(files: const []));

    expect(result.getLeft().toNullable(), isA<ValidationFailure>());
    verifyNever(() => repository.addAttachments(any()));
  });

  test('rejects a title longer than the column allows', () async {
    final result = await useCase(
      sampleUpload(title: 'x' * (ProjectAttachmentUpload.titleMaxLength + 1)),
    );

    final failure = result.getLeft().toNullable();
    expect(failure, isA<ValidationFailure>());
    expect((failure! as ValidationFailure).fields.keys, ['title']);
    verifyNever(() => repository.addAttachments(any()));
  });

  test('returns the repository failure unchanged', () async {
    const failure = Left<Failure, List<ProjectAttachment>>(
      Failure.businessRule(
        message: 'Unsupported file type.',
        code: 'FILE_UPLOAD_FAILED',
      ),
    );
    when(
      () => repository.addAttachments(any()),
    ).thenAnswer((_) async => failure);

    expect(await useCase(sampleUpload()), failure);
  });
}
