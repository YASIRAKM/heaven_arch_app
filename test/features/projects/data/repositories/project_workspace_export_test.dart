import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/data/models/project_statement_export_model.dart';
import 'package:heavens_architecture/features/projects/data/repositories/project_workspace_repository_impl.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/project_files_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectsRemoteDataSource remote;
  late ProjectWorkspaceRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(sampleExportRequest()));

  setUp(() {
    remote = MockProjectsRemoteDataSource();
    repository = ProjectWorkspaceRepositoryImpl(remote);
  });

  test('exportStatement returns the export job', () async {
    when(() => remote.exportStatement(sampleExportRequest())).thenAnswer(
      (_) async => ProjectStatementExportModel.fromJson(exportJson()),
    );

    expect(
      await repository.exportStatement(sampleExportRequest()),
      Right<Failure, ProjectStatementExport>(sampleExport()),
    );
  });

  test('exportStatement maps RATE_LIMITED', () async {
    when(() => remote.exportStatement(any())).thenThrow(
      const ServerException(
        'Too many exports.',
        statusCode: 429,
        code: 'RATE_LIMITED',
      ),
    );

    final result = await repository.exportStatement(sampleExportRequest());

    expect(result.getLeft().toNullable(), isA<RateLimitedFailure>());
  });

  test('exportStatement maps IDEMPOTENCY_CONFLICT to a conflict', () async {
    when(() => remote.exportStatement(any())).thenThrow(
      const ServerException(
        'Key reused with another body.',
        statusCode: 409,
        code: 'IDEMPOTENCY_CONFLICT',
      ),
    );

    final result = await repository.exportStatement(sampleExportRequest());

    expect(result.getLeft().toNullable(), isA<ConflictFailure>());
  });
}
