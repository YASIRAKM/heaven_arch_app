import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/data/models/project_detail_model.dart';
import 'package:heavens_architecture/features/projects/data/repositories/project_attachments_repository_impl.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/project_files_fixtures.dart';
import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectsRemoteDataSource remote;
  late ProjectAttachmentsRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(sampleUpload()));

  setUp(() {
    remote = MockProjectsRemoteDataSource();
    repository = ProjectAttachmentsRepositoryImpl(remote);
  });

  test('listAttachments returns the server list', () async {
    when(() => remote.listAttachments(projectId)).thenAnswer(
      (_) async => [ProjectAttachmentModel.fromJson(attachmentJson())],
    );

    final result = await repository.listAttachments(projectId);

    expect(result.getRight().toNullable(), [sampleAttachment()]);
  });

  test('listAttachments maps a 404 for an unassigned project', () async {
    when(() => remote.listAttachments(projectId)).thenThrow(
      const ServerException(
        'Project not found.',
        statusCode: 404,
        code: 'NOT_FOUND',
      ),
    );

    final result = await repository.listAttachments(projectId);

    expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
  });

  test('addAttachments returns the created attachments', () async {
    final upload = sampleUpload();
    when(() => remote.addAttachments(upload)).thenAnswer(
      (_) async => [ProjectAttachmentModel.fromJson(attachmentJson())],
    );

    final result = await repository.addAttachments(upload);

    expect(result, isA<Right<Failure, List<ProjectAttachment>>>());
    expect(result.getRight().toNullable(), [sampleAttachment()]);
  });

  test('addAttachments maps FILE_UPLOAD_FAILED to a business rule', () async {
    when(() => remote.addAttachments(any())).thenThrow(
      const ServerException(
        'Unsupported file type.',
        statusCode: 400,
        code: 'FILE_UPLOAD_FAILED',
      ),
    );

    final result = await repository.addAttachments(sampleUpload());

    expect(result.getLeft().toNullable(), isA<BusinessRuleFailure>());
  });

  test('addAttachments maps a lost connection to a network failure', () async {
    when(
      () => remote.addAttachments(any()),
    ).thenThrow(const NetworkException('offline'));

    final result = await repository.addAttachments(sampleUpload());

    expect(result.getLeft().toNullable(), isA<NetworkFailure>());
  });
}
