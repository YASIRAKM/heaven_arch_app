import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/export_project_statement.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/project_files_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectWorkspaceRepository repository;
  late ExportProjectStatement useCase;

  setUpAll(() => registerFallbackValue(sampleExportRequest()));

  setUp(() {
    repository = MockProjectWorkspaceRepository();
    useCase = ExportProjectStatement(repository);
  });

  test('returns the repository result unchanged', () async {
    final request = sampleExportRequest(
      from: DateTime.utc(2026, 10),
      to: DateTime.utc(2026, 10, 31),
    );
    final expected = Right<Failure, ProjectStatementExport>(sampleExport());
    when(
      () => repository.exportStatement(request),
    ).thenAnswer((_) async => expected);

    expect(await useCase(request), expected);
  });

  test('passes an open range through for the server default', () async {
    final expected = Right<Failure, ProjectStatementExport>(sampleExport());
    when(
      () => repository.exportStatement(any()),
    ).thenAnswer((_) async => expected);

    expect(await useCase(sampleExportRequest()), expected);
  });

  test('rejects to before from without calling the API', () async {
    final result = await useCase(
      sampleExportRequest(
        from: DateTime.utc(2026, 11),
        to: DateTime.utc(2026, 10),
      ),
    );

    expect(result.getLeft().toNullable(), isA<ValidationFailure>());
    verifyNever(() => repository.exportStatement(any()));
  });
}
