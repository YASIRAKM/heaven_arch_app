import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/get_settlement_preview.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/settlement_domain_fixtures.dart';
import '../../helpers/settlement_mocks.dart';

void main() {
  late MockSettlementRepository repository;

  setUp(() => repository = MockSettlementRepository());

  test('returns the repository preview unchanged', () async {
    final expected = Right<Failure, Settlement>(samplePreview());
    when(
      () => repository.getPreview(projectId),
    ).thenAnswer((_) async => expected);

    expect(await GetSettlementPreview(repository)(projectId), expected);
  });

  test('returns the repository failure unchanged', () async {
    const expected = Left<Failure, Settlement>(
      Failure.notFound(message: 'Project not found'),
    );
    when(
      () => repository.getPreview(projectId),
    ).thenAnswer((_) async => expected);

    expect(await GetSettlementPreview(repository)(projectId), expected);
  });
}
