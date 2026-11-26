// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bills_read_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Today, injectable so month boundaries are testable.

@ProviderFor(billsClock)
final billsClockProvider = BillsClockProvider._();

/// Today, injectable so month boundaries are testable.

final class BillsClockProvider
    extends
        $FunctionalProvider<
          DateTime Function(),
          DateTime Function(),
          DateTime Function()
        >
    with $Provider<DateTime Function()> {
  /// Today, injectable so month boundaries are testable.
  BillsClockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billsClockProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billsClockHash();

  @$internal
  @override
  $ProviderElement<DateTime Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DateTime Function() create(Ref ref) {
    return billsClock(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime Function()>(value),
    );
  }
}

String _$billsClockHash() => r'c4ba62a88430f6a1faf735ab1ec07b2d712f3915';

/// One page of the queue for the status in the URL.

@ProviderFor(billsPage)
final billsPageProvider = BillsPageFamily._();

/// One page of the queue for the status in the URL.

final class BillsPageProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<MaterialBill>>,
          Paged<MaterialBill>,
          FutureOr<Paged<MaterialBill>>
        >
    with
        $FutureModifier<Paged<MaterialBill>>,
        $FutureProvider<Paged<MaterialBill>> {
  /// One page of the queue for the status in the URL.
  BillsPageProvider._({
    required BillsPageFamily super.from,
    required MaterialBillStatus? super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'billsPageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$billsPageHash();

  @override
  String toString() {
    return r'billsPageProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Paged<MaterialBill>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Paged<MaterialBill>> create(Ref ref) {
    final argument = this.argument as MaterialBillStatus?;
    return billsPage(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BillsPageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$billsPageHash() => r'0e54866ff56b140785aad308bc3e8dd768854b65';

/// One page of the queue for the status in the URL.

final class BillsPageFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Paged<MaterialBill>>,
          MaterialBillStatus?
        > {
  BillsPageFamily._()
    : super(
        retry: noAutoRetry,
        name: r'billsPageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of the queue for the status in the URL.

  BillsPageProvider call(MaterialBillStatus? status) =>
      BillsPageProvider._(argument: status, from: this);

  @override
  String toString() => r'billsPageProvider';
}

/// Draft, reviewed and posted-this-month counts, each from a one-item page.

@ProviderFor(billsMetrics)
final billsMetricsProvider = BillsMetricsProvider._();

/// Draft, reviewed and posted-this-month counts, each from a one-item page.

final class BillsMetricsProvider
    extends
        $FunctionalProvider<
          AsyncValue<BillsMetrics>,
          BillsMetrics,
          FutureOr<BillsMetrics>
        >
    with $FutureModifier<BillsMetrics>, $FutureProvider<BillsMetrics> {
  /// Draft, reviewed and posted-this-month counts, each from a one-item page.
  BillsMetricsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'billsMetricsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billsMetricsHash();

  @$internal
  @override
  $FutureProviderElement<BillsMetrics> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<BillsMetrics> create(Ref ref) {
    return billsMetrics(ref);
  }
}

String _$billsMetricsHash() => r'4df429b68054aef26753c754d53e2f12d730c46a';

/// One bill with lines, returns and attachments.

@ProviderFor(billDetail)
final billDetailProvider = BillDetailFamily._();

/// One bill with lines, returns and attachments.

final class BillDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<MaterialBill>,
          MaterialBill,
          FutureOr<MaterialBill>
        >
    with $FutureModifier<MaterialBill>, $FutureProvider<MaterialBill> {
  /// One bill with lines, returns and attachments.
  BillDetailProvider._({
    required BillDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'billDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$billDetailHash();

  @override
  String toString() {
    return r'billDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MaterialBill> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MaterialBill> create(Ref ref) {
    final argument = this.argument as String;
    return billDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BillDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$billDetailHash() => r'64cfc802a90746fddbe808ac0f484d2f4248dbc8';

/// One bill with lines, returns and attachments.

final class BillDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<MaterialBill>, String> {
  BillDetailFamily._()
    : super(
        retry: noAutoRetry,
        name: r'billDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One bill with lines, returns and attachments.

  BillDetailProvider call(String billId) =>
      BillDetailProvider._(argument: billId, from: this);

  @override
  String toString() => r'billDetailProvider';
}
