import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/get_advance_project_summary.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockClientAdvancesRepository r;
  late GetAdvanceProjectSummary useCase;

  setUp(() {
    r = MockClientAdvancesRepository();
    useCase = GetAdvanceProjectSummary(r);
  });

  test('returns the repository result unchanged', () async {
    final value = sampleSummary();
    when(
      () => r.getProjectSummary(projectId),
    ).thenAnswer((_) async => Right<Failure, AdvanceProjectSummary>(value));

    expect(
      await useCase(projectId),
      Right<Failure, AdvanceProjectSummary>(value),
    );
    verify(() => r.getProjectSummary(projectId)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.invalidState(message: 'Not allowed.');
    when(
      () => r.getProjectSummary(projectId),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(projectId),
      const Left<Failure, AdvanceProjectSummary>(failure),
    );
  });
}
