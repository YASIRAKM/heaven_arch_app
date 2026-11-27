// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'advances_queries.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(clientAdvances)
final clientAdvancesProvider = ClientAdvancesFamily._();

final class ClientAdvancesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ClientAdvance>>,
          List<ClientAdvance>,
          FutureOr<List<ClientAdvance>>
        >
    with
        $FutureModifier<List<ClientAdvance>>,
        $FutureProvider<List<ClientAdvance>> {
  ClientAdvancesProvider._({
    required ClientAdvancesFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'clientAdvancesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$clientAdvancesHash();

  @override
  String toString() {
    return r'clientAdvancesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ClientAdvance>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ClientAdvance>> create(Ref ref) {
    final argument = this.argument as String;
    return clientAdvances(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ClientAdvancesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$clientAdvancesHash() => r'76987b51e4337d34db0800d8a4d565b40fbbbb9e';

final class ClientAdvancesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ClientAdvance>>, String> {
  ClientAdvancesFamily._()
    : super(
        retry: noAutoRetry,
        name: r'clientAdvancesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ClientAdvancesProvider call(String projectId) =>
      ClientAdvancesProvider._(argument: projectId, from: this);

  @override
  String toString() => r'clientAdvancesProvider';
}

@ProviderFor(advanceProjectSummary)
final advanceProjectSummaryProvider = AdvanceProjectSummaryFamily._();

final class AdvanceProjectSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<AdvanceProjectSummary>,
          AdvanceProjectSummary,
          FutureOr<AdvanceProjectSummary>
        >
    with
        $FutureModifier<AdvanceProjectSummary>,
        $FutureProvider<AdvanceProjectSummary> {
  AdvanceProjectSummaryProvider._({
    required AdvanceProjectSummaryFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'advanceProjectSummaryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$advanceProjectSummaryHash();

  @override
  String toString() {
    return r'advanceProjectSummaryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AdvanceProjectSummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AdvanceProjectSummary> create(Ref ref) {
    final argument = this.argument as String;
    return advanceProjectSummary(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdvanceProjectSummaryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$advanceProjectSummaryHash() =>
    r'3318514c50c9ad8a0a1001cb4b2e94c76ffb3180';

final class AdvanceProjectSummaryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AdvanceProjectSummary>, String> {
  AdvanceProjectSummaryFamily._()
    : super(
        retry: noAutoRetry,
        name: r'advanceProjectSummaryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdvanceProjectSummaryProvider call(String projectId) =>
      AdvanceProjectSummaryProvider._(argument: projectId, from: this);

  @override
  String toString() => r'advanceProjectSummaryProvider';
}

@ProviderFor(employeeAdvances)
final employeeAdvancesProvider = EmployeeAdvancesFamily._();

final class EmployeeAdvancesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<EmployeeAdvance>>,
          List<EmployeeAdvance>,
          FutureOr<List<EmployeeAdvance>>
        >
    with
        $FutureModifier<List<EmployeeAdvance>>,
        $FutureProvider<List<EmployeeAdvance>> {
  EmployeeAdvancesProvider._({
    required EmployeeAdvancesFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'employeeAdvancesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$employeeAdvancesHash();

  @override
  String toString() {
    return r'employeeAdvancesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<EmployeeAdvance>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<EmployeeAdvance>> create(Ref ref) {
    final argument = this.argument as String;
    return employeeAdvances(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is EmployeeAdvancesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$employeeAdvancesHash() => r'41fc3cfb632d43baca5cdb7b1871d495efb4b043';

final class EmployeeAdvancesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<EmployeeAdvance>>, String> {
  EmployeeAdvancesFamily._()
    : super(
        retry: noAutoRetry,
        name: r'employeeAdvancesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  EmployeeAdvancesProvider call(String employeeId) =>
      EmployeeAdvancesProvider._(argument: employeeId, from: this);

  @override
  String toString() => r'employeeAdvancesProvider';
}

@ProviderFor(advanceEmployee)
final advanceEmployeeProvider = AdvanceEmployeeFamily._();

final class AdvanceEmployeeProvider
    extends
        $FunctionalProvider<
          AsyncValue<AdvanceEmployee>,
          AdvanceEmployee,
          FutureOr<AdvanceEmployee>
        >
    with $FutureModifier<AdvanceEmployee>, $FutureProvider<AdvanceEmployee> {
  AdvanceEmployeeProvider._({
    required AdvanceEmployeeFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'advanceEmployeeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$advanceEmployeeHash();

  @override
  String toString() {
    return r'advanceEmployeeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AdvanceEmployee> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AdvanceEmployee> create(Ref ref) {
    final argument = this.argument as String;
    return advanceEmployee(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdvanceEmployeeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$advanceEmployeeHash() => r'e5e1572d3430b1a18e55dbf65eee71fd4a14c7ef';

final class AdvanceEmployeeFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AdvanceEmployee>, String> {
  AdvanceEmployeeFamily._()
    : super(
        retry: noAutoRetry,
        name: r'advanceEmployeeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdvanceEmployeeProvider call(String employeeId) =>
      AdvanceEmployeeProvider._(argument: employeeId, from: this);

  @override
  String toString() => r'advanceEmployeeProvider';
}

@ProviderFor(advanceProjects)
final advanceProjectsProvider = AdvanceProjectsFamily._();

final class AdvanceProjectsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<AdvanceProject>>,
          Paged<AdvanceProject>,
          FutureOr<Paged<AdvanceProject>>
        >
    with
        $FutureModifier<Paged<AdvanceProject>>,
        $FutureProvider<Paged<AdvanceProject>> {
  AdvanceProjectsProvider._({
    required AdvanceProjectsFamily super.from,
    required PartySearchParams super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'advanceProjectsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$advanceProjectsHash();

  @override
  String toString() {
    return r'advanceProjectsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Paged<AdvanceProject>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Paged<AdvanceProject>> create(Ref ref) {
    final argument = this.argument as PartySearchParams;
    return advanceProjects(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdvanceProjectsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$advanceProjectsHash() => r'4fa66ccef880ec472bef404abf63d6a7fca1897f';

final class AdvanceProjectsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Paged<AdvanceProject>>,
          PartySearchParams
        > {
  AdvanceProjectsFamily._()
    : super(
        retry: noAutoRetry,
        name: r'advanceProjectsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdvanceProjectsProvider call(PartySearchParams params) =>
      AdvanceProjectsProvider._(argument: params, from: this);

  @override
  String toString() => r'advanceProjectsProvider';
}

@ProviderFor(advanceEmployees)
final advanceEmployeesProvider = AdvanceEmployeesFamily._();

final class AdvanceEmployeesProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<AdvanceEmployee>>,
          Paged<AdvanceEmployee>,
          FutureOr<Paged<AdvanceEmployee>>
        >
    with
        $FutureModifier<Paged<AdvanceEmployee>>,
        $FutureProvider<Paged<AdvanceEmployee>> {
  AdvanceEmployeesProvider._({
    required AdvanceEmployeesFamily super.from,
    required PartySearchParams super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'advanceEmployeesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$advanceEmployeesHash();

  @override
  String toString() {
    return r'advanceEmployeesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Paged<AdvanceEmployee>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Paged<AdvanceEmployee>> create(Ref ref) {
    final argument = this.argument as PartySearchParams;
    return advanceEmployees(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdvanceEmployeesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$advanceEmployeesHash() => r'7f98bbabafbdf34b3ee56b9d3987fe527e755abd';

final class AdvanceEmployeesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Paged<AdvanceEmployee>>,
          PartySearchParams
        > {
  AdvanceEmployeesFamily._()
    : super(
        retry: noAutoRetry,
        name: r'advanceEmployeesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdvanceEmployeesProvider call(PartySearchParams params) =>
      AdvanceEmployeesProvider._(argument: params, from: this);

  @override
  String toString() => r'advanceEmployeesProvider';
}

/// Every cash account, including inactive ones so historical receipts and
/// advances still resolve their account name.

@ProviderFor(allCashAccounts)
final allCashAccountsProvider = AllCashAccountsProvider._();

/// Every cash account, including inactive ones so historical receipts and
/// advances still resolve their account name.

final class AllCashAccountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CashAccountOption>>,
          List<CashAccountOption>,
          FutureOr<List<CashAccountOption>>
        >
    with
        $FutureModifier<List<CashAccountOption>>,
        $FutureProvider<List<CashAccountOption>> {
  /// Every cash account, including inactive ones so historical receipts and
  /// advances still resolve their account name.
  AllCashAccountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'allCashAccountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$allCashAccountsHash();

  @$internal
  @override
  $FutureProviderElement<List<CashAccountOption>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CashAccountOption>> create(Ref ref) {
    return allCashAccounts(ref);
  }
}

String _$allCashAccountsHash() => r'5daf5c672e5b2beef16b2bf1b72e6c4b19b7757d';

/// Active cash, bank and UPI accounts (Owner, Admin).

@ProviderFor(cashAccounts)
final cashAccountsProvider = CashAccountsProvider._();

/// Active cash, bank and UPI accounts (Owner, Admin).

final class CashAccountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CashAccountOption>>,
          List<CashAccountOption>,
          FutureOr<List<CashAccountOption>>
        >
    with
        $FutureModifier<List<CashAccountOption>>,
        $FutureProvider<List<CashAccountOption>> {
  /// Active cash, bank and UPI accounts (Owner, Admin).
  CashAccountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'cashAccountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashAccountsHash();

  @$internal
  @override
  $FutureProviderElement<List<CashAccountOption>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CashAccountOption>> create(Ref ref) {
    return cashAccounts(ref);
  }
}

String _$cashAccountsHash() => r'e0ff8810e04102900be21381fb32887bc144dba5';
