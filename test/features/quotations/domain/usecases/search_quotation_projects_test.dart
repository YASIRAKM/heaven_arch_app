import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/search_quotation_projects.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRepository repository;
  late SearchQuotationProjects useCase;

  setUp(() {
    repository = MockQuotationsRepository();
    useCase = SearchQuotationProjects(repository);
  });

  test('returns the repository result unchanged', () async {
    const expected = Right<Failure, Paged<QuotationProject>>(
      Paged(
        items: [project],
        page: 1,
        pageSize: 25,
        totalCount: 1,
        totalPages: 1,
      ),
    );
    when(
      () => repository.searchProjects(const PageRequest(search: 'villa')),
    ).thenAnswer((_) async => expected);

    final result = await useCase(const PageRequest(search: 'villa'));

    expect(result, same(expected));
    verify(
      () => repository.searchProjects(const PageRequest(search: 'villa')),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Quotation not found');
    when(
      () => repository.searchProjects(const PageRequest(search: 'villa')),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(const PageRequest(search: 'villa'));

    expect(result.getLeft().toNullable(), failure);
  });
}
