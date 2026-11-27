// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Search text and page position per view and status filter. The view and
/// filter live in the URL (`?view=&status=`), so they are family arguments.

@ProviderFor(ExpenseListQueryController)
final expenseListQueryControllerProvider = ExpenseListQueryControllerFamily._();

/// Search text and page position per view and status filter. The view and
/// filter live in the URL (`?view=&status=`), so they are family arguments.
final class ExpenseListQueryControllerProvider
    extends $NotifierProvider<ExpenseListQueryController, PageRequest> {
  /// Search text and page position per view and status filter. The view and
  /// filter live in the URL (`?view=&status=`), so they are family arguments.
  ExpenseListQueryControllerProvider._({
    required ExpenseListQueryControllerFamily super.from,
    required (AssetExpenseKind, ExpenseStatus?) super.argument,
  }) : super(
         retry: null,
         name: r'expenseListQueryControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$expenseListQueryControllerHash();

  @override
  String toString() {
    return r'expenseListQueryControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ExpenseListQueryController create() => ExpenseListQueryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PageRequest value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PageRequest>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ExpenseListQueryControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$expenseListQueryControllerHash() =>
    r'4ea3e8791c418928163441742b16ab13b2da7bd8';

/// Search text and page position per view and status filter. The view and
/// filter live in the URL (`?view=&status=`), so they are family arguments.

final class ExpenseListQueryControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ExpenseListQueryController,
          PageRequest,
          PageRequest,
          PageRequest,
          (AssetExpenseKind, ExpenseStatus?)
        > {
  ExpenseListQueryControllerFamily._()
    : super(
        retry: null,
        name: r'expenseListQueryControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Search text and page position per view and status filter. The view and
  /// filter live in the URL (`?view=&status=`), so they are family arguments.

  ExpenseListQueryControllerProvider call(
    AssetExpenseKind kind,
    ExpenseStatus? status,
  ) => ExpenseListQueryControllerProvider._(
    argument: (kind, status),
    from: this,
  );

  @override
  String toString() => r'expenseListQueryControllerProvider';
}

/// Search text and page position per view and status filter. The view and
/// filter live in the URL (`?view=&status=`), so they are family arguments.

abstract class _$ExpenseListQueryController extends $Notifier<PageRequest> {
  late final _$args = ref.$arg as (AssetExpenseKind, ExpenseStatus?);
  AssetExpenseKind get kind => _$args.$1;
  ExpenseStatus? get status => _$args.$2;

  PageRequest build(AssetExpenseKind kind, ExpenseStatus? status);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<PageRequest, PageRequest>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PageRequest, PageRequest>,
              PageRequest,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}

/// One page of a view (`GET /assets-and-expenses?kind=&status=`). Rebuilds
/// when the query changes, keeping the previous rows while it reloads.

@ProviderFor(ExpenseListController)
final expenseListControllerProvider = ExpenseListControllerFamily._();

/// One page of a view (`GET /assets-and-expenses?kind=&status=`). Rebuilds
/// when the query changes, keeping the previous rows while it reloads.
final class ExpenseListControllerProvider
    extends $AsyncNotifierProvider<ExpenseListController, Paged<AssetExpense>> {
  /// One page of a view (`GET /assets-and-expenses?kind=&status=`). Rebuilds
  /// when the query changes, keeping the previous rows while it reloads.
  ExpenseListControllerProvider._({
    required ExpenseListControllerFamily super.from,
    required (AssetExpenseKind, ExpenseStatus?) super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'expenseListControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$expenseListControllerHash();

  @override
  String toString() {
    return r'expenseListControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ExpenseListController create() => ExpenseListController();

  @override
  bool operator ==(Object other) {
    return other is ExpenseListControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$expenseListControllerHash() =>
    r'5279ce9571a784998b59d8ef74cd101be391f389';

/// One page of a view (`GET /assets-and-expenses?kind=&status=`). Rebuilds
/// when the query changes, keeping the previous rows while it reloads.

final class ExpenseListControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ExpenseListController,
          AsyncValue<Paged<AssetExpense>>,
          Paged<AssetExpense>,
          FutureOr<Paged<AssetExpense>>,
          (AssetExpenseKind, ExpenseStatus?)
        > {
  ExpenseListControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'expenseListControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of a view (`GET /assets-and-expenses?kind=&status=`). Rebuilds
  /// when the query changes, keeping the previous rows while it reloads.

  ExpenseListControllerProvider call(
    AssetExpenseKind kind,
    ExpenseStatus? status,
  ) => ExpenseListControllerProvider._(argument: (kind, status), from: this);

  @override
  String toString() => r'expenseListControllerProvider';
}

/// One page of a view (`GET /assets-and-expenses?kind=&status=`). Rebuilds
/// when the query changes, keeping the previous rows while it reloads.

abstract class _$ExpenseListController
    extends $AsyncNotifier<Paged<AssetExpense>> {
  late final _$args = ref.$arg as (AssetExpenseKind, ExpenseStatus?);
  AssetExpenseKind get kind => _$args.$1;
  ExpenseStatus? get status => _$args.$2;

  FutureOr<Paged<AssetExpense>> build(
    AssetExpenseKind kind,
    ExpenseStatus? status,
  );
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<Paged<AssetExpense>>, Paged<AssetExpense>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Paged<AssetExpense>>, Paged<AssetExpense>>,
              AsyncValue<Paged<AssetExpense>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}

/// Counts come from each list's `totalCount` with a page size of one; the
/// API has no summary endpoint for this module, and amounts are not summed
/// here (the reports feature owns totals).

@ProviderFor(EquipmentCountsController)
final equipmentCountsControllerProvider = EquipmentCountsControllerProvider._();

/// Counts come from each list's `totalCount` with a page size of one; the
/// API has no summary endpoint for this module, and amounts are not summed
/// here (the reports feature owns totals).
final class EquipmentCountsControllerProvider
    extends $AsyncNotifierProvider<EquipmentCountsController, EquipmentCounts> {
  /// Counts come from each list's `totalCount` with a page size of one; the
  /// API has no summary endpoint for this module, and amounts are not summed
  /// here (the reports feature owns totals).
  EquipmentCountsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'equipmentCountsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$equipmentCountsControllerHash();

  @$internal
  @override
  EquipmentCountsController create() => EquipmentCountsController();
}

String _$equipmentCountsControllerHash() =>
    r'f429422702ad49faa1b42c2a83732c4095d7e314';

/// Counts come from each list's `totalCount` with a page size of one; the
/// API has no summary endpoint for this module, and amounts are not summed
/// here (the reports feature owns totals).

abstract class _$EquipmentCountsController
    extends $AsyncNotifier<EquipmentCounts> {
  FutureOr<EquipmentCounts> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<EquipmentCounts>, EquipmentCounts>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<EquipmentCounts>, EquipmentCounts>,
              AsyncValue<EquipmentCounts>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Month-to-date overhead spend from the server's dashboard totals
/// (`GET /reports/dashboard`, `overheadExpenses`). Owner and Administrator
/// only: the page watches it only for those roles, so others never hit the
/// 403.

@ProviderFor(MonthToDateOverheadsController)
final monthToDateOverheadsControllerProvider =
    MonthToDateOverheadsControllerProvider._();

/// Month-to-date overhead spend from the server's dashboard totals
/// (`GET /reports/dashboard`, `overheadExpenses`). Owner and Administrator
/// only: the page watches it only for those roles, so others never hit the
/// 403.
final class MonthToDateOverheadsControllerProvider
    extends
        $AsyncNotifierProvider<
          MonthToDateOverheadsController,
          OverheadPeriodTotal
        > {
  /// Month-to-date overhead spend from the server's dashboard totals
  /// (`GET /reports/dashboard`, `overheadExpenses`). Owner and Administrator
  /// only: the page watches it only for those roles, so others never hit the
  /// 403.
  MonthToDateOverheadsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'monthToDateOverheadsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$monthToDateOverheadsControllerHash();

  @$internal
  @override
  MonthToDateOverheadsController create() => MonthToDateOverheadsController();
}

String _$monthToDateOverheadsControllerHash() =>
    r'3e6bc2fd014750c1c5fe0dccf29951071889a6c0';

/// Month-to-date overhead spend from the server's dashboard totals
/// (`GET /reports/dashboard`, `overheadExpenses`). Owner and Administrator
/// only: the page watches it only for those roles, so others never hit the
/// 403.

abstract class _$MonthToDateOverheadsController
    extends $AsyncNotifier<OverheadPeriodTotal> {
  FutureOr<OverheadPeriodTotal> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<OverheadPeriodTotal>, OverheadPeriodTotal>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OverheadPeriodTotal>, OverheadPeriodTotal>,
              AsyncValue<OverheadPeriodTotal>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// One record, by the `:expenseId` path parameter.

@ProviderFor(ExpenseDetailController)
final expenseDetailControllerProvider = ExpenseDetailControllerFamily._();

/// One record, by the `:expenseId` path parameter.
final class ExpenseDetailControllerProvider
    extends $AsyncNotifierProvider<ExpenseDetailController, AssetExpense> {
  /// One record, by the `:expenseId` path parameter.
  ExpenseDetailControllerProvider._({
    required ExpenseDetailControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'expenseDetailControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$expenseDetailControllerHash();

  @override
  String toString() {
    return r'expenseDetailControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ExpenseDetailController create() => ExpenseDetailController();

  @override
  bool operator ==(Object other) {
    return other is ExpenseDetailControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$expenseDetailControllerHash() =>
    r'6f988ef23a7eb884bbcb736698996976d67b688c';

/// One record, by the `:expenseId` path parameter.

final class ExpenseDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ExpenseDetailController,
          AsyncValue<AssetExpense>,
          AssetExpense,
          FutureOr<AssetExpense>,
          String
        > {
  ExpenseDetailControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'expenseDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One record, by the `:expenseId` path parameter.

  ExpenseDetailControllerProvider call(String expenseId) =>
      ExpenseDetailControllerProvider._(argument: expenseId, from: this);

  @override
  String toString() => r'expenseDetailControllerProvider';
}

/// One record, by the `:expenseId` path parameter.

abstract class _$ExpenseDetailController extends $AsyncNotifier<AssetExpense> {
  late final _$args = ref.$arg as String;
  String get expenseId => _$args;

  FutureOr<AssetExpense> build(String expenseId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AssetExpense>, AssetExpense>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AssetExpense>, AssetExpense>,
              AsyncValue<AssetExpense>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// Project names for the Allocation column and detail page. Any member may
/// list projects; supervisors see their assigned ones.

@ProviderFor(EquipmentProjectNamesController)
final equipmentProjectNamesControllerProvider =
    EquipmentProjectNamesControllerProvider._();

/// Project names for the Allocation column and detail page. Any member may
/// list projects; supervisors see their assigned ones.
final class EquipmentProjectNamesControllerProvider
    extends
        $AsyncNotifierProvider<
          EquipmentProjectNamesController,
          Map<String, String>
        > {
  /// Project names for the Allocation column and detail page. Any member may
  /// list projects; supervisors see their assigned ones.
  EquipmentProjectNamesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'equipmentProjectNamesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$equipmentProjectNamesControllerHash();

  @$internal
  @override
  EquipmentProjectNamesController create() => EquipmentProjectNamesController();
}

String _$equipmentProjectNamesControllerHash() =>
    r'e29ebbbc12f7dbba066982c0d3f97f111eaca124';

/// Project names for the Allocation column and detail page. Any member may
/// list projects; supervisors see their assigned ones.

abstract class _$EquipmentProjectNamesController
    extends $AsyncNotifier<Map<String, String>> {
  FutureOr<Map<String, String>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<Map<String, String>>, Map<String, String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Map<String, String>>, Map<String, String>>,
              AsyncValue<Map<String, String>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
