import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/get_project_settlements.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/settlement_domain_fixtures.dart';
import '../../helpers/settlement_mocks.dart';

void main() {
  late MockSettlementRepository repository;

  setUp(() => repository = MockSettlementRepository());

  test('returns the repository list unchanged', () async {
    final expected = Right<Failure, List<Settlement>>([sampleFinalized()]);
    when(
      () => repository.listForProject(projectId),
    ).thenAnswer((_) async => expected);

    expect(await GetProjectSettlements(repository)(projectId), expected);
  });

  test('returns a forbidden failure unchanged', () async {
    const expected = Left<Failure, List<Settlement>>(
      Failure.forbidden(message: 'Forbidden'),
    );
    when(
      () => repository.listForProject(projectId),
    ).thenAnswer((_) async => expected);

    expect(await GetProjectSettlements(repository)(projectId), expected);
  });
}
