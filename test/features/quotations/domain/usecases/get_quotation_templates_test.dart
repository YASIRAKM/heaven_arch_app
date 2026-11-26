import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_template.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/get_quotation_templates.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRepository repository;
  late GetQuotationTemplates useCase;

  setUp(() {
    repository = MockQuotationsRepository();
    useCase = GetQuotationTemplates(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = Right<Failure, List<QuotationTemplate>>([template()]);
    when(() => repository.getTemplates()).thenAnswer((_) async => expected);

    final result = await useCase(const NoParams());

    expect(result, same(expected));
    verify(() => repository.getTemplates()).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Quotation not found');
    when(
      () => repository.getTemplates(),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(const NoParams());

    expect(result.getLeft().toNullable(), failure);
  });
}
