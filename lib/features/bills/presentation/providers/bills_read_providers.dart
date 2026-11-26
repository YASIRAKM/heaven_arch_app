import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/bills/presentation/models/bills_metrics.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_list_query_controller.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bills_read_providers.g.dart';

// Bills review reads the material bill logic owned by the materials feature
// (`lib/features/materials/di/materials_providers.dart`, which exposes domain
// types only). See docs/features/bills/02-logic.md, "Shared logic".

/// Scope key of [BillsListQueryController] for a status filter.
String billsScope(MaterialBillStatus? status) => status?.name ?? 'all';

/// Today, injectable so month boundaries are testable.
@riverpod
DateTime Function() billsClock(Ref ref) => DateTime.now;

/// One page of the queue for the status in the URL.
@Riverpod(retry: noAutoRetry)
Future<Paged<MaterialBill>> billsPage(
  Ref ref,
  MaterialBillStatus? status,
) async {
  ref.watch(dataRevisionProvider(DataTopic.materialBills));
  final query = ref.watch(
    billsListQueryControllerProvider(billsScope(status)),
  );
  final result = await ref
      .watch(getMaterialBillsProvider)
      .call(
        MaterialBillQuery(
          page: query.page,
          status: status,
          search: query.isSearching ? query.search : null,
        ),
      );
  return resultToFuture(result);
}

/// Draft, reviewed and posted-this-month counts, each from a one-item page.
@Riverpod(retry: noAutoRetry)
Future<BillsMetrics> billsMetrics(Ref ref) async {
  ref.watch(dataRevisionProvider(DataTopic.materialBills));
  final getBills = ref.watch(getMaterialBillsProvider);
  final now = ref.watch(billsClockProvider)();
  final firstDay = DateTime.utc(now.year, now.month);
  final lastDay = DateTime.utc(now.year, now.month + 1, 0);

  final drafts = getBills(
    const MaterialBillQuery(pageSize: 1, status: MaterialBillStatus.draft),
  );
  final reviewed = getBills(
    const MaterialBillQuery(pageSize: 1, status: MaterialBillStatus.reviewed),
  );
  final posted = getBills(
    MaterialBillQuery(
      pageSize: 1,
      status: MaterialBillStatus.posted,
      from: firstDay,
      to: lastDay,
    ),
  );

  final draftPage = await resultToFuture(await drafts);
  final reviewedPage = await resultToFuture(await reviewed);
  final postedPage = await resultToFuture(await posted);
  return BillsMetrics(
    drafts: draftPage.totalCount,
    reviewed: reviewedPage.totalCount,
    postedThisMonth: postedPage.totalCount,
    nextDraftId: draftPage.items.isEmpty ? null : draftPage.items.first.id,
  );
}

/// One bill with lines, returns and attachments.
@Riverpod(retry: noAutoRetry)
Future<MaterialBill> billDetail(Ref ref, String billId) async {
  ref.watch(dataRevisionProvider(DataTopic.materialBills));
  return resultToFuture(
    await ref.watch(getMaterialBillProvider).call(billId),
  );
}
