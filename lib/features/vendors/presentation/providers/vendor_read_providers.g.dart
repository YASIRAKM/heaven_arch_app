// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_read_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(vendorDetail)
final vendorDetailProvider = VendorDetailFamily._();

final class VendorDetailProvider
    extends $FunctionalProvider<AsyncValue<Vendor>, Vendor, FutureOr<Vendor>>
    with $FutureModifier<Vendor>, $FutureProvider<Vendor> {
  VendorDetailProvider._({
    required VendorDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'vendorDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$vendorDetailHash();

  @override
  String toString() {
    return r'vendorDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Vendor> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Vendor> create(Ref ref) {
    final argument = this.argument as String;
    return vendorDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VendorDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$vendorDetailHash() => r'274aad03a918d15fd3808dd133f00952475388ea';

final class VendorDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Vendor>, String> {
  VendorDetailFamily._()
    : super(
        retry: noAutoRetry,
        name: r'vendorDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VendorDetailProvider call(String vendorId) =>
      VendorDetailProvider._(argument: vendorId, from: this);

  @override
  String toString() => r'vendorDetailProvider';
}

/// Owner and Administrator only (`ManageOperations`).

@ProviderFor(vendorLedger)
final vendorLedgerProvider = VendorLedgerFamily._();

/// Owner and Administrator only (`ManageOperations`).

final class VendorLedgerProvider
    extends
        $FunctionalProvider<
          AsyncValue<VendorLedger>,
          VendorLedger,
          FutureOr<VendorLedger>
        >
    with $FutureModifier<VendorLedger>, $FutureProvider<VendorLedger> {
  /// Owner and Administrator only (`ManageOperations`).
  VendorLedgerProvider._({
    required VendorLedgerFamily super.from,
    required (String, VendorLedgerPeriod) super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'vendorLedgerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$vendorLedgerHash();

  @override
  String toString() {
    return r'vendorLedgerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<VendorLedger> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<VendorLedger> create(Ref ref) {
    final argument = this.argument as (String, VendorLedgerPeriod);
    return vendorLedger(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is VendorLedgerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$vendorLedgerHash() => r'f8ef2cdbaef01b49b6bce72ace22f4b17b71c449';

/// Owner and Administrator only (`ManageOperations`).

final class VendorLedgerFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<VendorLedger>,
          (String, VendorLedgerPeriod)
        > {
  VendorLedgerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'vendorLedgerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owner and Administrator only (`ManageOperations`).

  VendorLedgerProvider call(String vendorId, VendorLedgerPeriod period) =>
      VendorLedgerProvider._(argument: (vendorId, period), from: this);

  @override
  String toString() => r'vendorLedgerProvider';
}

/// Whether [vendorId]'s opening balance was already corrected in a way the
/// server cannot reverse again (see [hasUnreversibleOpeningCorrection]).
/// Read from the all-dates statement when Edit vendor opens, so Owner and
/// Administrator only, the same roles that can edit.

@ProviderFor(vendorOpeningAlreadyCorrected)
final vendorOpeningAlreadyCorrectedProvider =
    VendorOpeningAlreadyCorrectedFamily._();

/// Whether [vendorId]'s opening balance was already corrected in a way the
/// server cannot reverse again (see [hasUnreversibleOpeningCorrection]).
/// Read from the all-dates statement when Edit vendor opens, so Owner and
/// Administrator only, the same roles that can edit.

final class VendorOpeningAlreadyCorrectedProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Whether [vendorId]'s opening balance was already corrected in a way the
  /// server cannot reverse again (see [hasUnreversibleOpeningCorrection]).
  /// Read from the all-dates statement when Edit vendor opens, so Owner and
  /// Administrator only, the same roles that can edit.
  VendorOpeningAlreadyCorrectedProvider._({
    required VendorOpeningAlreadyCorrectedFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'vendorOpeningAlreadyCorrectedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$vendorOpeningAlreadyCorrectedHash();

  @override
  String toString() {
    return r'vendorOpeningAlreadyCorrectedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    final argument = this.argument as String;
    return vendorOpeningAlreadyCorrected(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VendorOpeningAlreadyCorrectedProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$vendorOpeningAlreadyCorrectedHash() =>
    r'5d5e26e9e7fa68ac05660161cba3d75e69e031e1';

/// Whether [vendorId]'s opening balance was already corrected in a way the
/// server cannot reverse again (see [hasUnreversibleOpeningCorrection]).
/// Read from the all-dates statement when Edit vendor opens, so Owner and
/// Administrator only, the same roles that can edit.

final class VendorOpeningAlreadyCorrectedFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<bool>, String> {
  VendorOpeningAlreadyCorrectedFamily._()
    : super(
        retry: noAutoRetry,
        name: r'vendorOpeningAlreadyCorrectedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Whether [vendorId]'s opening balance was already corrected in a way the
  /// server cannot reverse again (see [hasUnreversibleOpeningCorrection]).
  /// Read from the all-dates statement when Edit vendor opens, so Owner and
  /// Administrator only, the same roles that can edit.

  VendorOpeningAlreadyCorrectedProvider call(String vendorId) =>
      VendorOpeningAlreadyCorrectedProvider._(argument: vendorId, from: this);

  @override
  String toString() => r'vendorOpeningAlreadyCorrectedProvider';
}

/// Owner and Administrator only (`ManageOperations`).

@ProviderFor(vendorPayments)
final vendorPaymentsProvider = VendorPaymentsFamily._();

/// Owner and Administrator only (`ManageOperations`).

final class VendorPaymentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<VendorPayment>>,
          List<VendorPayment>,
          FutureOr<List<VendorPayment>>
        >
    with
        $FutureModifier<List<VendorPayment>>,
        $FutureProvider<List<VendorPayment>> {
  /// Owner and Administrator only (`ManageOperations`).
  VendorPaymentsProvider._({
    required VendorPaymentsFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'vendorPaymentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$vendorPaymentsHash();

  @override
  String toString() {
    return r'vendorPaymentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<VendorPayment>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<VendorPayment>> create(Ref ref) {
    final argument = this.argument as String;
    return vendorPayments(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VendorPaymentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$vendorPaymentsHash() => r'13e4ac6c97bb3e7b096f4e70b3851d68eea5b34b';

/// Owner and Administrator only (`ManageOperations`).

final class VendorPaymentsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<VendorPayment>>, String> {
  VendorPaymentsFamily._()
    : super(
        retry: noAutoRetry,
        name: r'vendorPaymentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owner and Administrator only (`ManageOperations`).

  VendorPaymentsProvider call(String vendorId) =>
      VendorPaymentsProvider._(argument: vendorId, from: this);

  @override
  String toString() => r'vendorPaymentsProvider';
}

/// Active accounts a vendor can be paid from (Owner and Administrator).
/// Read when the payment form opens, never on page load.

@ProviderFor(vendorCashAccounts)
final vendorCashAccountsProvider = VendorCashAccountsProvider._();

/// Active accounts a vendor can be paid from (Owner and Administrator).
/// Read when the payment form opens, never on page load.

final class VendorCashAccountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<VendorCashAccount>>,
          List<VendorCashAccount>,
          FutureOr<List<VendorCashAccount>>
        >
    with
        $FutureModifier<List<VendorCashAccount>>,
        $FutureProvider<List<VendorCashAccount>> {
  /// Active accounts a vendor can be paid from (Owner and Administrator).
  /// Read when the payment form opens, never on page load.
  VendorCashAccountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'vendorCashAccountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vendorCashAccountsHash();

  @$internal
  @override
  $FutureProviderElement<List<VendorCashAccount>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<VendorCashAccount>> create(Ref ref) {
    return vendorCashAccounts(ref);
  }
}

String _$vendorCashAccountsHash() =>
    r'8b356f37b25b81abf4a73b1d51bd8d73963ac0bb';
