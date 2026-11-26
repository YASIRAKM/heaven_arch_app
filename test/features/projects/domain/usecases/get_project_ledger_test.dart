import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/get_project_ledger.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectWorkspaceRepository r;
  late GetProjectLedger useCase;

  setUp(() {
    r = MockProjectWorkspaceRepository();
    useCase = GetProjectLedger(r);
  });

  test('returns the repository result unchanged', () async {
    final value = sampleLedger();
    when(
      () => r.getLedger(
        projectId: projectId,
        from: DateTime.utc(2026),
        to: DateTime.utc(2026, 12, 31),
      ),
    ).thenAnswer((_) async => Right<Failure, ProjectLedger>(value));

    expect(
      await useCase(
        ProjectLedgerParams(
          projectId: projectId,
          from: DateTime.utc(2026),
          to: DateTime.utc(2026, 12, 31),
        ),
      ),
      Right<Failure, ProjectLedger>(value),
    );
    verify(
      () => r.getLedger(
        projectId: projectId,
        from: DateTime.utc(2026),
        to: DateTime.utc(2026, 12, 31),
      ),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.getLedger(
        projectId: projectId,
        from: DateTime.utc(2026),
        to: DateTime.utc(2026, 12, 31),
      ),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(
        ProjectLedgerParams(
          projectId: projectId,
          from: DateTime.utc(2026),
          to: DateTime.utc(2026, 12, 31),
        ),
      ),
      const Left<Failure, ProjectLedger>(failure),
    );
  });
}
