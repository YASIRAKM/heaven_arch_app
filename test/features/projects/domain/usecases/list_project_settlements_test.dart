import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_project_settlements.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectWorkspaceRepository r;
  late ListProjectSettlements useCase;

  setUp(() {
    r = MockProjectWorkspaceRepository();
    useCase = ListProjectSettlements(r);
  });

  test('returns the repository result unchanged', () async {
    final value = [sampleSettlement()];
    when(
      () => r.listSettlements(projectId),
    ).thenAnswer((_) async => Right<Failure, List<ProjectSettlement>>(value));

    expect(
      await useCase(projectId),
      Right<Failure, List<ProjectSettlement>>(value),
    );
    verify(() => r.listSettlements(projectId)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.listSettlements(projectId),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(projectId),
      const Left<Failure, List<ProjectSettlement>>(failure),
    );
  });
}
