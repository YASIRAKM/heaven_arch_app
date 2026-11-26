import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/get_settlement_preview.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectWorkspaceRepository r;
  late GetSettlementPreview useCase;

  setUp(() {
    r = MockProjectWorkspaceRepository();
    useCase = GetSettlementPreview(r);
  });

  test('returns the repository result unchanged', () async {
    final value = sampleSettlement(id: null);
    when(
      () => r.getSettlementPreview(projectId),
    ).thenAnswer((_) async => Right<Failure, ProjectSettlement>(value));

    expect(await useCase(projectId), Right<Failure, ProjectSettlement>(value));
    verify(() => r.getSettlementPreview(projectId)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.getSettlementPreview(projectId),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(projectId),
      const Left<Failure, ProjectSettlement>(failure),
    );
  });
}
