import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';
import 'package:heavens_architecture/features/equipment/presentation/models/equipment_counts.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'equipment_controllers.g.dart';

/// A use case result as a future for `AsyncNotifier.build`; a failure stays
/// a [Failure] so the shared mapper can show it.
Future<T> equipmentResult<T>(Either<Failure, T> result) => result.fold(
  (failure) => Future<T>.error(failure, StackTrace.current),
  Future<T>.value,
);

/// Search text and page position per view and status filter. The view and
/// filter live in the URL (`?view=&status=`), so they are family arguments.
@riverpod
class ExpenseListQueryController extends _$ExpenseListQueryController {
  static const debounce = Duration(milliseconds: 300);

  Timer? _timer;

  @override
  PageRequest build(AssetExpenseKind kind, ExpenseStatus? status) {
    ref.onDispose(() => _timer?.cancel());
    return const PageRequest();
  }

  /// Applies [text] after a short pause, back on the first page.
  void search(String text) {
    _timer?.cancel();
    _timer = Timer(debounce, () {
      if (!ref.mounted) return;
      final trimmed = text.trim();
      if (trimmed == (state.search ?? '')) return;
      state = PageRequest(
        pageSize: state.pageSize,
        search: trimmed.isEmpty ? null : trimmed,
      );
    });
  }

  void goToPage(int page) => state = PageRequest(
    page: page,
    pageSize: state.pageSize,
    search: state.search,
  );
}

/// One page of a view (`GET /assets-and-expenses?kind=&status=`). Rebuilds
/// when the query changes, keeping the previous rows while it reloads.
@Riverpod(retry: noAutoRetry)
class ExpenseListController extends _$ExpenseListController {
  @override
  Future<Paged<AssetExpense>> build(
    AssetExpenseKind kind,
    ExpenseStatus? status,
  ) async {
    ref.watch(ledgerRevisionProvider);
    final page = ref.watch(expenseListQueryControllerProvider(kind, status));
    final result = await ref
        .watch(getAssetExpensesProvider)
        .call(AssetExpenseListQuery(page: page, kind: kind, status: status));
    return equipmentResult(result);
  }
}

/// Counts come from each list's `totalCount` with a page size of one; the
/// API has no summary endpoint for this module, and amounts are not summed
/// here (the reports feature owns totals).
@Riverpod(retry: noAutoRetry)
class EquipmentCountsController extends _$EquipmentCountsController {
  @override
  Future<EquipmentCounts> build() async {
    ref.watch(ledgerRevisionProvider);
    final getList = ref.watch(getAssetExpensesProvider);
    Future<int> count(AssetExpenseKind kind) async {
      final result = await getList(
        AssetExpenseListQuery(
          page: const PageRequest(pageSize: 1),
          kind: kind,
          status: ExpenseStatus.active,
        ),
      );
      return equipmentResult(result.map((page) => page.totalCount));
    }

    final counts = await Future.wait([
      count(AssetExpenseKind.asset),
      count(AssetExpenseKind.overhead),
      count(AssetExpenseKind.siteExpense),
    ]);
    return EquipmentCounts(
      equipment: counts[0],
      overheads: counts[1],
      siteExpenses: counts[2],
    );
  }
}

/// Month-to-date overhead spend from the server's dashboard totals
/// (`GET /reports/dashboard`, `overheadExpenses`). Owner and Administrator
/// only: the page watches it only for those roles, so others never hit the
/// 403.
@Riverpod(retry: noAutoRetry)
class MonthToDateOverheadsController extends _$MonthToDateOverheadsController {
  @override
  Future<OverheadPeriodTotal> build() async {
    ref.watch(ledgerRevisionProvider);
    final result = await ref
        .watch(getMonthToDateOverheadsProvider)
        .call(const NoParams());
    return equipmentResult(result);
  }
}

/// One record, by the `:expenseId` path parameter.
@Riverpod(retry: noAutoRetry)
class ExpenseDetailController extends _$ExpenseDetailController {
  @override
  Future<AssetExpense> build(String expenseId) async {
    ref.watch(ledgerRevisionProvider);
    final result = await ref.watch(getAssetExpenseProvider).call(expenseId);
    return equipmentResult(result);
  }
}

/// Project names for the Allocation column and detail page. Any member may
/// list projects; supervisors see their assigned ones.
@Riverpod(retry: noAutoRetry)
class EquipmentProjectNamesController
    extends _$EquipmentProjectNamesController {
  @override
  Future<Map<String, String>> build() async {
    ref.watch(dataRevisionProvider(DataTopic.projects));
    final result = await ref
        .watch(getEquipmentProjectOptionsProvider)
        .call(const NoParams());
    return equipmentResult(
      result.map((options) => {for (final o in options) o.id: o.name}),
    );
  }
}
