import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/get_project_quotations.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRepository repository;
  late GetProjectQuotations useCase;

  setUp(() {
    repository = MockQuotationsRepository();
    useCase = GetProjectQuotations(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = Right<Failure, List<QuotationSummary>>([summary()]);
    when(
      () => repository.getProjectQuotations(projectId),
    ).thenAnswer((_) async => expected);

    final result = await useCase(projectId);

    expect(result, same(expected));
    verify(() => repository.getProjectQuotations(projectId)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Quotation not found');
    when(
      () => repository.getProjectQuotations(projectId),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(projectId);

    expect(result.getLeft().toNullable(), failure);
  });
}
