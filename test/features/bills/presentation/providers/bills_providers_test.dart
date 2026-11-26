import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bill_actions_controller.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_list_query_controller.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_providers.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_read_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:mocktail/mocktail.dart';

import '../../../materials/fixtures/materials_fixtures.dart';
import '../../../materials/materials_mocks.dart';

void main() {
  late MockMaterialBillRepository bills;

  setUpAll(() => registerFallbackValue(const MaterialBillQuery()));

  setUp(() => bills = MockMaterialBillRepository());

  ProviderContainer container() => ProviderContainer.test(
    overrides: [
      billsMaterialBillRepositoryProvider.overrideWithValue(bills),
      billsClockProvider.overrideWithValue(() => DateTime(2026, 2, 10)),
    ],
  );

  const failure = Failure.notFound(message: 'Missing');

  group('billsPage', () {
    test('goes from loading to the server page', () async {
      when(
        () => bills.getBills(any()),
      ).thenAnswer((_) async => Right(pageOf([bill])));
      final c = container();
      final sub = c.listen(billsPageProvider(null), (_, _) {});

      expect(sub.read().isLoading, isTrue);
      final page = await c.read(billsPageProvider(null).future);

      expect(page.items.single.id, billId);
    });

    test('goes from loading to the failure', () async {
      when(
        () => bills.getBills(any()),
      ).thenAnswer((_) async => const Left(failure));
      final c = container()..listen(billsPageProvider(null), (_, _) {});

      await expectLater(
        c.read(billsPageProvider(null).future),
        throwsA(failure),
      );
    });

    test('sends the status and the page of its scope', () async {
      when(
        () => bills.getBills(any()),
      ).thenAnswer((_) async => Right(pageOf([bill])));
      final c = container()
        ..listen(billsPageProvider(MaterialBillStatus.reviewed), (_, _) {});
      c
          .read(
            billsListQueryControllerProvider(
              billsScope(MaterialBillStatus.reviewed),
            ).notifier,
          )
          .setPage(2);

      await c.read(billsPageProvider(MaterialBillStatus.reviewed).future);

      final query =
          verify(() => bills.getBills(captureAny())).captured.last
              as MaterialBillQuery;
      expect(query.status, MaterialBillStatus.reviewed);
      expect(query.page, 2);
    });
  });

  test('billsMetrics counts each status and finds the next draft', () async {
    when(() => bills.getBills(any())).thenAnswer((invocation) async {
      final query = invocation.positionalArguments.single as MaterialBillQuery;
      return Right(switch (query.status) {
        MaterialBillStatus.draft => pageOf([bill], totalCount: 5),
        MaterialBillStatus.reviewed => pageOf([bill], totalCount: 2),
        _ => pageOf([bill], totalCount: 9),
      });
    });
    final c = container()..listen(billsMetricsProvider, (_, _) {});

    final metrics = await c.read(billsMetricsProvider.future);

    expect(metrics.drafts, 5);
    expect(metrics.reviewed, 2);
    expect(metrics.postedThisMonth, 9);
    expect(metrics.nextDraftId, billId);
    final posted = verify(() => bills.getBills(captureAny())).captured
        .cast<MaterialBillQuery>()
        .singleWhere((q) => q.status == MaterialBillStatus.posted);
    expect(posted.from, DateTime.utc(2026, 2));
    expect(posted.to, DateTime.utc(2026, 2, 28));
  });

  test('billsMetrics has no next draft when none waits', () async {
    when(
      () => bills.getBills(any()),
    ).thenAnswer((_) async => Right(pageOf<MaterialBill>(const [])));
    final c = container()..listen(billsMetricsProvider, (_, _) {});

    final metrics = await c.read(billsMetricsProvider.future);

    expect(metrics.nextDraftId, isNull);
  });

  group('BillActionsController', () {
    test('review succeeds and refreshes every bill screen', () async {
      when(() => bills.reviewBill(billId)).thenAnswer(
        (_) async => Right(billWith(status: MaterialBillStatus.reviewed)),
      );
      final c = container();
      final provider = billActionsControllerProvider(billId);
      c.listen(provider, (_, _) {});

      final pending = c.read(provider.notifier).review();
      expect(c.read(provider).isRunning, isTrue);
      await pending;

      expect(c.read(provider).result!.status, MaterialBillStatus.reviewed);
      expect(c.read(provider.notifier).action, BillAction.review);
      expect(c.read(dataRevisionProvider(DataTopic.materialBills)), 1);
    });

    test('void sends the reason and keeps a failure', () async {
      const invalid = Failure.invalidState(message: 'Already voided');
      when(
        () => bills.voidBill(billId, reason: 'Duplicate'),
      ).thenAnswer((_) async => const Left(invalid));
      final c = container();
      final provider = billActionsControllerProvider(billId);
      c.listen(provider, (_, _) {});

      await c.read(provider.notifier).voidBill('Duplicate');

      expect(c.read(provider).failure, invalid);
      expect(c.read(provider.notifier).action, BillAction.voidBill);
      expect(c.read(dataRevisionProvider(DataTopic.materialBills)), 0);
    });

    test('a second submit while running is ignored', () async {
      when(() => bills.reviewBill(billId)).thenAnswer((_) async => Right(bill));
      final c = container();
      final provider = billActionsControllerProvider(billId);
      c.listen(provider, (_, _) {});

      final first = c.read(provider.notifier).review();
      await c.read(provider.notifier).review();
      await first;

      verify(() => bills.reviewBill(billId)).called(1);
    });
  });

  test('billDetail reloads after a write elsewhere', () async {
    when(() => bills.getBill(billId)).thenAnswer((_) async => Right(bill));
    final c = container()..listen(billDetailProvider(billId), (_, _) {});
    await c.read(billDetailProvider(billId).future);

    c.read(dataRevisionProvider(DataTopic.materialBills).notifier).bump();
    await c.read(billDetailProvider(billId).future);

    verify(() => bills.getBill(billId)).called(2);
  });

  testWidgets('BillsListQueryController debounces search', (tester) async {
    final c = container();
    final provider = billsListQueryControllerProvider('all');
    c.listen(provider, (_, _) {});

    c.read(provider.notifier).setSearch(' kaveri ');
    expect(c.read(provider).search, '');
    await tester.pump(BillsListQueryController.debounce);

    expect(c.read(provider).search, 'kaveri');
  });
}
