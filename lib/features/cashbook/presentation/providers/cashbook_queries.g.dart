// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cashbook_queries.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The cashbook of one period and account (`GET /cashbook`).

@ProviderFor(cashbook)
final cashbookProvider = CashbookFamily._();

/// The cashbook of one period and account (`GET /cashbook`).

final class CashbookProvider
    extends
        $FunctionalProvider<AsyncValue<Cashbook>, Cashbook, FutureOr<Cashbook>>
    with $FutureModifier<Cashbook>, $FutureProvider<Cashbook> {
  /// The cashbook of one period and account (`GET /cashbook`).
  CashbookProvider._({
    required CashbookFamily super.from,
    required CashbookPeriod super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'cashbookProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$cashbookHash();

  @override
  String toString() {
    return r'cashbookProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Cashbook> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Cashbook> create(Ref ref) {
    final argument = this.argument as CashbookPeriod;
    return cashbook(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CashbookProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$cashbookHash() => r'5ac8ae24ea26b1988000a86d6f1c818558deac88';

/// The cashbook of one period and account (`GET /cashbook`).

final class CashbookFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Cashbook>, CashbookPeriod> {
  CashbookFamily._()
    : super(
        retry: noAutoRetry,
        name: r'cashbookProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The cashbook of one period and account (`GET /cashbook`).

  CashbookProvider call(CashbookPeriod period) =>
      CashbookProvider._(argument: period, from: this);

  @override
  String toString() => r'cashbookProvider';
}

/// Every cash account with its current balance (`GET /cash-accounts`).

@ProviderFor(cashbookAccounts)
final cashbookAccountsProvider = CashbookAccountsProvider._();

/// Every cash account with its current balance (`GET /cash-accounts`).

final class CashbookAccountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CashAccount>>,
          List<CashAccount>,
          FutureOr<List<CashAccount>>
        >
    with
        $FutureModifier<List<CashAccount>>,
        $FutureProvider<List<CashAccount>> {
  /// Every cash account with its current balance (`GET /cash-accounts`).
  CashbookAccountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'cashbookAccountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashbookAccountsHash();

  @$internal
  @override
  $FutureProviderElement<List<CashAccount>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CashAccount>> create(Ref ref) {
    return cashbookAccounts(ref);
  }
}

String _$cashbookAccountsHash() => r'57451bf087d895dcc664cab066c44b0e83450836';
