import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/get_quotation_project.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRepository repository;
  late GetQuotationProject useCase;

  setUp(() {
    repository = MockQuotationsRepository();
    useCase = GetQuotationProject(repository);
  });

  test('returns the repository result unchanged', () async {
    const expected = Right<Failure, QuotationProject>(project);
    when(
      () => repository.getProject(projectId),
    ).thenAnswer((_) async => expected);

    final result = await useCase(projectId);

    expect(result, same(expected));
    verify(() => repository.getProject(projectId)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Project not found');
    when(
      () => repository.getProject(projectId),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(projectId);

    expect(result.getLeft().toNullable(), failure);
  });
}
