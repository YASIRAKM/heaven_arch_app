import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_list_search.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_queries.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotations_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRepository repository;

  setUpAll(() => registerFallbackValue(const PageRequest()));

  setUp(() => repository = MockQuotationsRepository());

  ProviderContainer container() => ProviderContainer.test(
    overrides: [quotationsRepositoryProvider.overrideWithValue(repository)],
  );

  group('projectQuotationsProvider', () {
    test('loads, then holds the rows', () async {
      when(
        () => repository.getProjectQuotations(projectId),
      ).thenAnswer((_) async => Right([summary()]));
      final c = container();
      final sub = c.listen(projectQuotationsProvider(projectId), (_, _) {});

      expect(sub.read(), isA<AsyncLoading<Object?>>());
      final rows = await c.read(projectQuotationsProvider(projectId).future);

      expect(rows.single.quotationNumber, 'QT-2043');
    });

    test('loads, then fails with the use case Failure', () async {
      const failure = Failure.notFound(message: 'missing');
      when(
        () => repository.getProjectQuotations(projectId),
      ).thenAnswer((_) async => const Left(failure));
      final c = container()
        ..listen(projectQuotationsProvider(projectId), (_, _) {});

      await expectLater(
        c.read(projectQuotationsProvider(projectId).future),
        throwsA(failure),
      );
      expect(c.read(projectQuotationsProvider(projectId)).error, failure);
    });
  });

  group('quotationDetailProvider', () {
    test('loads the quotation', () async {
      when(
        () => repository.getQuotation(quotationId),
      ).thenAnswer((_) async => Right(quotation()));
      final c = container()
        ..listen(quotationDetailProvider(quotationId), (_, _) {});

      final q = await c.read(quotationDetailProvider(quotationId).future);

      expect(q.id, quotationId);
    });

    test('fails with NotFoundFailure', () async {
      const failure = Failure.notFound(message: 'missing');
      when(
        () => repository.getQuotation(quotationId),
      ).thenAnswer((_) async => const Left(failure));
      final c = container()
        ..listen(quotationDetailProvider(quotationId), (_, _) {});

      await expectLater(
        c.read(quotationDetailProvider(quotationId).future),
        throwsA(failure),
      );
    });
  });

  test('quotationTemplatesProvider loads templates', () async {
    when(
      () => repository.getTemplates(),
    ).thenAnswer((_) async => Right([template()]));
    final c = container()..listen(quotationTemplatesProvider, (_, _) {});

    final templates = await c.read(quotationTemplatesProvider.future);

    expect(templates.single.id, 'default-residential');
  });

  test('quotationProjectOptionsProvider asks for the largest page', () async {
    when(() => repository.searchProjects(any())).thenAnswer(
      (_) async => const Right(
        Paged(
          items: [project],
          page: 1,
          pageSize: 200,
          totalCount: 1,
          totalPages: 1,
        ),
      ),
    );
    final c = container()..listen(quotationProjectOptionsProvider, (_, _) {});

    final page = await c.read(quotationProjectOptionsProvider.future);

    expect(page.items.single, project);
    verify(
      () => repository.searchProjects(const PageRequest(pageSize: 200)),
    ).called(1);
  });

  test('QuotationListSearch updates and clears', () {
    final c = container()..listen(quotationListSearchProvider, (_, _) {});

    c.read(quotationListSearchProvider.notifier).update('QT-20');
    expect(c.read(quotationListSearchProvider), 'QT-20');

    c.read(quotationListSearchProvider.notifier).clear();
    expect(c.read(quotationListSearchProvider), '');
  });
}
