// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cashbook_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cashbookRemoteDataSource)
final cashbookRemoteDataSourceProvider = CashbookRemoteDataSourceProvider._();

final class CashbookRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          CashbookRemoteDataSource,
          CashbookRemoteDataSource,
          CashbookRemoteDataSource
        >
    with $Provider<CashbookRemoteDataSource> {
  CashbookRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cashbookRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashbookRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<CashbookRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CashbookRemoteDataSource create(Ref ref) {
    return cashbookRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CashbookRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CashbookRemoteDataSource>(value),
    );
  }
}

String _$cashbookRemoteDataSourceHash() =>
    r'a99c3069daf5482b85ac5599eaf921476216718d';

@ProviderFor(cashbookAccountsRepository)
final cashbookAccountsRepositoryProvider =
    CashbookAccountsRepositoryProvider._();

final class CashbookAccountsRepositoryProvider
    extends
        $FunctionalProvider<
          CashAccountsRepository,
          CashAccountsRepository,
          CashAccountsRepository
        >
    with $Provider<CashAccountsRepository> {
  CashbookAccountsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cashbookAccountsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashbookAccountsRepositoryHash();

  @$internal
  @override
  $ProviderElement<CashAccountsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CashAccountsRepository create(Ref ref) {
    return cashbookAccountsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CashAccountsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CashAccountsRepository>(value),
    );
  }
}

String _$cashbookAccountsRepositoryHash() =>
    r'9dbbabc27d327f8121226eefcbb94134442a5b94';

@ProviderFor(cashbookRepository)
final cashbookRepositoryProvider = CashbookRepositoryProvider._();

final class CashbookRepositoryProvider
    extends
        $FunctionalProvider<
          CashbookRepository,
          CashbookRepository,
          CashbookRepository
        >
    with $Provider<CashbookRepository> {
  CashbookRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cashbookRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashbookRepositoryHash();

  @$internal
  @override
  $ProviderElement<CashbookRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CashbookRepository create(Ref ref) {
    return cashbookRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CashbookRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CashbookRepository>(value),
    );
  }
}

String _$cashbookRepositoryHash() =>
    r'41f5bac3dce645973ae34b7a8c4808ac9e5910c7';

@ProviderFor(getCashAccounts)
final getCashAccountsProvider = GetCashAccountsProvider._();

final class GetCashAccountsProvider
    extends
        $FunctionalProvider<GetCashAccounts, GetCashAccounts, GetCashAccounts>
    with $Provider<GetCashAccounts> {
  GetCashAccountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getCashAccountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getCashAccountsHash();

  @$internal
  @override
  $ProviderElement<GetCashAccounts> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetCashAccounts create(Ref ref) {
    return getCashAccounts(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetCashAccounts value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetCashAccounts>(value),
    );
  }
}

String _$getCashAccountsHash() => r'4a7a91f2f04a3e0d72ad0b6d9af226f164dc5a55';

@ProviderFor(createCashAccount)
final createCashAccountProvider = CreateCashAccountProvider._();

final class CreateCashAccountProvider
    extends
        $FunctionalProvider<
          CreateCashAccount,
          CreateCashAccount,
          CreateCashAccount
        >
    with $Provider<CreateCashAccount> {
  CreateCashAccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createCashAccountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createCashAccountHash();

  @$internal
  @override
  $ProviderElement<CreateCashAccount> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CreateCashAccount create(Ref ref) {
    return createCashAccount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateCashAccount value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateCashAccount>(value),
    );
  }
}

String _$createCashAccountHash() => r'27deff28fc8e48bb4ae484df200df1bce5c94f3f';

@ProviderFor(updateCashAccount)
final updateCashAccountProvider = UpdateCashAccountProvider._();

final class UpdateCashAccountProvider
    extends
        $FunctionalProvider<
          UpdateCashAccount,
          UpdateCashAccount,
          UpdateCashAccount
        >
    with $Provider<UpdateCashAccount> {
  UpdateCashAccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateCashAccountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateCashAccountHash();

  @$internal
  @override
  $ProviderElement<UpdateCashAccount> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdateCashAccount create(Ref ref) {
    return updateCashAccount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateCashAccount value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateCashAccount>(value),
    );
  }
}

String _$updateCashAccountHash() => r'821c0083fdd893be2cf7be231d2741862bd6f7aa';

@ProviderFor(getCashbook)
final getCashbookProvider = GetCashbookProvider._();

final class GetCashbookProvider
    extends $FunctionalProvider<GetCashbook, GetCashbook, GetCashbook>
    with $Provider<GetCashbook> {
  GetCashbookProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getCashbookProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getCashbookHash();

  @$internal
  @override
  $ProviderElement<GetCashbook> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetCashbook create(Ref ref) {
    return getCashbook(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetCashbook value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetCashbook>(value),
    );
  }
}

String _$getCashbookHash() => r'1f4213a152db85c72b308f660f7dd130c87366fd';

@ProviderFor(addManualCashEntry)
final addManualCashEntryProvider = AddManualCashEntryProvider._();

final class AddManualCashEntryProvider
    extends
        $FunctionalProvider<
          AddManualCashEntry,
          AddManualCashEntry,
          AddManualCashEntry
        >
    with $Provider<AddManualCashEntry> {
  AddManualCashEntryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addManualCashEntryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addManualCashEntryHash();

  @$internal
  @override
  $ProviderElement<AddManualCashEntry> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AddManualCashEntry create(Ref ref) {
    return addManualCashEntry(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AddManualCashEntry value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AddManualCashEntry>(value),
    );
  }
}

String _$addManualCashEntryHash() =>
    r'a394c5cb7f483f3327bba6b6a60e1f8c263a8adf';

@ProviderFor(transferCash)
final transferCashProvider = TransferCashProvider._();

final class TransferCashProvider
    extends $FunctionalProvider<TransferCash, TransferCash, TransferCash>
    with $Provider<TransferCash> {
  TransferCashProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transferCashProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transferCashHash();

  @$internal
  @override
  $ProviderElement<TransferCash> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TransferCash create(Ref ref) {
    return transferCash(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TransferCash value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TransferCash>(value),
    );
  }
}

String _$transferCashHash() => r'c389e5251e440714fa8ede28c2cfd386afff1e0b';

@ProviderFor(reconcileCashEntries)
final reconcileCashEntriesProvider = ReconcileCashEntriesProvider._();

final class ReconcileCashEntriesProvider
    extends
        $FunctionalProvider<
          ReconcileCashEntries,
          ReconcileCashEntries,
          ReconcileCashEntries
        >
    with $Provider<ReconcileCashEntries> {
  ReconcileCashEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reconcileCashEntriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reconcileCashEntriesHash();

  @$internal
  @override
  $ProviderElement<ReconcileCashEntries> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReconcileCashEntries create(Ref ref) {
    return reconcileCashEntries(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReconcileCashEntries value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReconcileCashEntries>(value),
    );
  }
}

String _$reconcileCashEntriesHash() =>
    r'df1a6a053eb883021e93b48ee64a19987e157df2';
