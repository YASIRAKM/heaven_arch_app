// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_lookup_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The business's first day of the payroll week, for the generate form.

@ProviderFor(payrollWeekConvention)
final payrollWeekConventionProvider = PayrollWeekConventionProvider._();

/// The business's first day of the payroll week, for the generate form.

final class PayrollWeekConventionProvider
    extends
        $FunctionalProvider<
          AsyncValue<PayrollWeekDay>,
          PayrollWeekDay,
          FutureOr<PayrollWeekDay>
        >
    with $FutureModifier<PayrollWeekDay>, $FutureProvider<PayrollWeekDay> {
  /// The business's first day of the payroll week, for the generate form.
  PayrollWeekConventionProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'payrollWeekConventionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payrollWeekConventionHash();

  @$internal
  @override
  $FutureProviderElement<PayrollWeekDay> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PayrollWeekDay> create(Ref ref) {
    return payrollWeekConvention(ref);
  }
}

String _$payrollWeekConventionHash() =>
    r'33e1dab4c603fced159be831b279bf449151b9e4';

/// Active employees for payroll forms: the first page at the API's maximum
/// size (200). Larger crews need a searchable picker (follow-up).

@ProviderFor(payrollEmployeeOptions)
final payrollEmployeeOptionsProvider = PayrollEmployeeOptionsProvider._();

/// Active employees for payroll forms: the first page at the API's maximum
/// size (200). Larger crews need a searchable picker (follow-up).

final class PayrollEmployeeOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PayrollEmployeeOption>>,
          List<PayrollEmployeeOption>,
          FutureOr<List<PayrollEmployeeOption>>
        >
    with
        $FutureModifier<List<PayrollEmployeeOption>>,
        $FutureProvider<List<PayrollEmployeeOption>> {
  /// Active employees for payroll forms: the first page at the API's maximum
  /// size (200). Larger crews need a searchable picker (follow-up).
  PayrollEmployeeOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'payrollEmployeeOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payrollEmployeeOptionsHash();

  @$internal
  @override
  $FutureProviderElement<List<PayrollEmployeeOption>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PayrollEmployeeOption>> create(Ref ref) {
    return payrollEmployeeOptions(ref);
  }
}

String _$payrollEmployeeOptionsHash() =>
    r'35ae2ba4d9a53a3a8eaf16842786a91ec513783e';

/// Accounts a payment can be paid from, for the mark-paid form.

@ProviderFor(payrollCashAccounts)
final payrollCashAccountsProvider = PayrollCashAccountsProvider._();

/// Accounts a payment can be paid from, for the mark-paid form.

final class PayrollCashAccountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PayrollCashAccount>>,
          List<PayrollCashAccount>,
          FutureOr<List<PayrollCashAccount>>
        >
    with
        $FutureModifier<List<PayrollCashAccount>>,
        $FutureProvider<List<PayrollCashAccount>> {
  /// Accounts a payment can be paid from, for the mark-paid form.
  PayrollCashAccountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'payrollCashAccountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payrollCashAccountsHash();

  @$internal
  @override
  $FutureProviderElement<List<PayrollCashAccount>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PayrollCashAccount>> create(Ref ref) {
    return payrollCashAccounts(ref);
  }
}

String _$payrollCashAccountsHash() =>
    r'2dfc40a07f52fa3a94452601d8f7a77d8a39fec7';
