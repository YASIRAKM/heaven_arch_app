// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(payrollRemoteDataSource)
final payrollRemoteDataSourceProvider = PayrollRemoteDataSourceProvider._();

final class PayrollRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          PayrollRemoteDataSource,
          PayrollRemoteDataSource,
          PayrollRemoteDataSource
        >
    with $Provider<PayrollRemoteDataSource> {
  PayrollRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'payrollRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payrollRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<PayrollRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PayrollRemoteDataSource create(Ref ref) {
    return payrollRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PayrollRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PayrollRemoteDataSource>(value),
    );
  }
}

String _$payrollRemoteDataSourceHash() =>
    r'537026967307a600997e88ca2f4ca4e3fb1b0ea3';

@ProviderFor(payrollRunRepository)
final payrollRunRepositoryProvider = PayrollRunRepositoryProvider._();

final class PayrollRunRepositoryProvider
    extends
        $FunctionalProvider<
          PayrollRunRepository,
          PayrollRunRepository,
          PayrollRunRepository
        >
    with $Provider<PayrollRunRepository> {
  PayrollRunRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'payrollRunRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payrollRunRepositoryHash();

  @$internal
  @override
  $ProviderElement<PayrollRunRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PayrollRunRepository create(Ref ref) {
    return payrollRunRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PayrollRunRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PayrollRunRepository>(value),
    );
  }
}

String _$payrollRunRepositoryHash() =>
    r'b08f395c84c7ee50bc1917194f22a68a4ec9eb95';

@ProviderFor(payrollDeductionRepository)
final payrollDeductionRepositoryProvider =
    PayrollDeductionRepositoryProvider._();

final class PayrollDeductionRepositoryProvider
    extends
        $FunctionalProvider<
          PayrollDeductionRepository,
          PayrollDeductionRepository,
          PayrollDeductionRepository
        >
    with $Provider<PayrollDeductionRepository> {
  PayrollDeductionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'payrollDeductionRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payrollDeductionRepositoryHash();

  @$internal
  @override
  $ProviderElement<PayrollDeductionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PayrollDeductionRepository create(Ref ref) {
    return payrollDeductionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PayrollDeductionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PayrollDeductionRepository>(value),
    );
  }
}

String _$payrollDeductionRepositoryHash() =>
    r'd24b9272203535cc2649613c255309fd681d5dd4';

@ProviderFor(payrollLookupRepository)
final payrollLookupRepositoryProvider = PayrollLookupRepositoryProvider._();

final class PayrollLookupRepositoryProvider
    extends
        $FunctionalProvider<
          PayrollLookupRepository,
          PayrollLookupRepository,
          PayrollLookupRepository
        >
    with $Provider<PayrollLookupRepository> {
  PayrollLookupRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'payrollLookupRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payrollLookupRepositoryHash();

  @$internal
  @override
  $ProviderElement<PayrollLookupRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PayrollLookupRepository create(Ref ref) {
    return payrollLookupRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PayrollLookupRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PayrollLookupRepository>(value),
    );
  }
}

String _$payrollLookupRepositoryHash() =>
    r'9784c31e890530e23413469fc8514e737465792b';

@ProviderFor(listPayrollRuns)
final listPayrollRunsProvider = ListPayrollRunsProvider._();

final class ListPayrollRunsProvider
    extends
        $FunctionalProvider<ListPayrollRuns, ListPayrollRuns, ListPayrollRuns>
    with $Provider<ListPayrollRuns> {
  ListPayrollRunsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listPayrollRunsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listPayrollRunsHash();

  @$internal
  @override
  $ProviderElement<ListPayrollRuns> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ListPayrollRuns create(Ref ref) {
    return listPayrollRuns(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListPayrollRuns value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListPayrollRuns>(value),
    );
  }
}

String _$listPayrollRunsHash() => r'4952e06e0e029f0ceda09163bfdd6ea1369911c0';

@ProviderFor(getPayrollRun)
final getPayrollRunProvider = GetPayrollRunProvider._();

final class GetPayrollRunProvider
    extends $FunctionalProvider<GetPayrollRun, GetPayrollRun, GetPayrollRun>
    with $Provider<GetPayrollRun> {
  GetPayrollRunProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getPayrollRunProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getPayrollRunHash();

  @$internal
  @override
  $ProviderElement<GetPayrollRun> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetPayrollRun create(Ref ref) {
    return getPayrollRun(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetPayrollRun value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetPayrollRun>(value),
    );
  }
}

String _$getPayrollRunHash() => r'cdb245f6bb2f9712ac88482bf136f8f4e1edb7ed';

@ProviderFor(generatePayrollRun)
final generatePayrollRunProvider = GeneratePayrollRunProvider._();

final class GeneratePayrollRunProvider
    extends
        $FunctionalProvider<
          GeneratePayrollRun,
          GeneratePayrollRun,
          GeneratePayrollRun
        >
    with $Provider<GeneratePayrollRun> {
  GeneratePayrollRunProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'generatePayrollRunProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$generatePayrollRunHash();

  @$internal
  @override
  $ProviderElement<GeneratePayrollRun> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GeneratePayrollRun create(Ref ref) {
    return generatePayrollRun(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GeneratePayrollRun value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GeneratePayrollRun>(value),
    );
  }
}

String _$generatePayrollRunHash() =>
    r'626cc16fd998b207fdadba3acd6c937424ad5cef';

@ProviderFor(approvePayrollRun)
final approvePayrollRunProvider = ApprovePayrollRunProvider._();

final class ApprovePayrollRunProvider
    extends
        $FunctionalProvider<
          ApprovePayrollRun,
          ApprovePayrollRun,
          ApprovePayrollRun
        >
    with $Provider<ApprovePayrollRun> {
  ApprovePayrollRunProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'approvePayrollRunProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$approvePayrollRunHash();

  @$internal
  @override
  $ProviderElement<ApprovePayrollRun> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ApprovePayrollRun create(Ref ref) {
    return approvePayrollRun(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApprovePayrollRun value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApprovePayrollRun>(value),
    );
  }
}

String _$approvePayrollRunHash() => r'64cc0dc69d154c58649a9ab8884de90a7416bcd5';

@ProviderFor(markPayrollPaymentPaid)
final markPayrollPaymentPaidProvider = MarkPayrollPaymentPaidProvider._();

final class MarkPayrollPaymentPaidProvider
    extends
        $FunctionalProvider<
          MarkPayrollPaymentPaid,
          MarkPayrollPaymentPaid,
          MarkPayrollPaymentPaid
        >
    with $Provider<MarkPayrollPaymentPaid> {
  MarkPayrollPaymentPaidProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markPayrollPaymentPaidProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markPayrollPaymentPaidHash();

  @$internal
  @override
  $ProviderElement<MarkPayrollPaymentPaid> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkPayrollPaymentPaid create(Ref ref) {
    return markPayrollPaymentPaid(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkPayrollPaymentPaid value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkPayrollPaymentPaid>(value),
    );
  }
}

String _$markPayrollPaymentPaidHash() =>
    r'9bcc5868499bb79d481a113ced74f8a84c511e57';

@ProviderFor(cancelPayrollPayment)
final cancelPayrollPaymentProvider = CancelPayrollPaymentProvider._();

final class CancelPayrollPaymentProvider
    extends
        $FunctionalProvider<
          CancelPayrollPayment,
          CancelPayrollPayment,
          CancelPayrollPayment
        >
    with $Provider<CancelPayrollPayment> {
  CancelPayrollPaymentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cancelPayrollPaymentProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cancelPayrollPaymentHash();

  @$internal
  @override
  $ProviderElement<CancelPayrollPayment> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CancelPayrollPayment create(Ref ref) {
    return cancelPayrollPayment(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CancelPayrollPayment value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CancelPayrollPayment>(value),
    );
  }
}

String _$cancelPayrollPaymentHash() =>
    r'71e8548d123675e23bf06dfd638e180cb5b7f330';

@ProviderFor(listPayrollDeductions)
final listPayrollDeductionsProvider = ListPayrollDeductionsProvider._();

final class ListPayrollDeductionsProvider
    extends
        $FunctionalProvider<
          ListPayrollDeductions,
          ListPayrollDeductions,
          ListPayrollDeductions
        >
    with $Provider<ListPayrollDeductions> {
  ListPayrollDeductionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listPayrollDeductionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listPayrollDeductionsHash();

  @$internal
  @override
  $ProviderElement<ListPayrollDeductions> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ListPayrollDeductions create(Ref ref) {
    return listPayrollDeductions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListPayrollDeductions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListPayrollDeductions>(value),
    );
  }
}

String _$listPayrollDeductionsHash() =>
    r'99bffe519b87b94b5a236eef8b4a148e8660a139';

@ProviderFor(createPayrollDeduction)
final createPayrollDeductionProvider = CreatePayrollDeductionProvider._();

final class CreatePayrollDeductionProvider
    extends
        $FunctionalProvider<
          CreatePayrollDeduction,
          CreatePayrollDeduction,
          CreatePayrollDeduction
        >
    with $Provider<CreatePayrollDeduction> {
  CreatePayrollDeductionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createPayrollDeductionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createPayrollDeductionHash();

  @$internal
  @override
  $ProviderElement<CreatePayrollDeduction> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CreatePayrollDeduction create(Ref ref) {
    return createPayrollDeduction(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreatePayrollDeduction value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreatePayrollDeduction>(value),
    );
  }
}

String _$createPayrollDeductionHash() =>
    r'e8e393a201904863f9b52ca8647146c9ec245784';

@ProviderFor(updatePayrollDeduction)
final updatePayrollDeductionProvider = UpdatePayrollDeductionProvider._();

final class UpdatePayrollDeductionProvider
    extends
        $FunctionalProvider<
          UpdatePayrollDeduction,
          UpdatePayrollDeduction,
          UpdatePayrollDeduction
        >
    with $Provider<UpdatePayrollDeduction> {
  UpdatePayrollDeductionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updatePayrollDeductionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updatePayrollDeductionHash();

  @$internal
  @override
  $ProviderElement<UpdatePayrollDeduction> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdatePayrollDeduction create(Ref ref) {
    return updatePayrollDeduction(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdatePayrollDeduction value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdatePayrollDeduction>(value),
    );
  }
}

String _$updatePayrollDeductionHash() =>
    r'80f70a1c7e3b1f8af8fb4cdc679dcb63ed3a9960';

@ProviderFor(deletePayrollDeduction)
final deletePayrollDeductionProvider = DeletePayrollDeductionProvider._();

final class DeletePayrollDeductionProvider
    extends
        $FunctionalProvider<
          DeletePayrollDeduction,
          DeletePayrollDeduction,
          DeletePayrollDeduction
        >
    with $Provider<DeletePayrollDeduction> {
  DeletePayrollDeductionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deletePayrollDeductionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deletePayrollDeductionHash();

  @$internal
  @override
  $ProviderElement<DeletePayrollDeduction> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeletePayrollDeduction create(Ref ref) {
    return deletePayrollDeduction(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeletePayrollDeduction value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeletePayrollDeduction>(value),
    );
  }
}

String _$deletePayrollDeductionHash() =>
    r'7c9ee2dc048d1b2ca2ea82614b156c415914bc20';

@ProviderFor(listPayrollEmployeeOptions)
final listPayrollEmployeeOptionsProvider =
    ListPayrollEmployeeOptionsProvider._();

final class ListPayrollEmployeeOptionsProvider
    extends
        $FunctionalProvider<
          ListPayrollEmployeeOptions,
          ListPayrollEmployeeOptions,
          ListPayrollEmployeeOptions
        >
    with $Provider<ListPayrollEmployeeOptions> {
  ListPayrollEmployeeOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listPayrollEmployeeOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listPayrollEmployeeOptionsHash();

  @$internal
  @override
  $ProviderElement<ListPayrollEmployeeOptions> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ListPayrollEmployeeOptions create(Ref ref) {
    return listPayrollEmployeeOptions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListPayrollEmployeeOptions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListPayrollEmployeeOptions>(value),
    );
  }
}

String _$listPayrollEmployeeOptionsHash() =>
    r'c4e986781ed80c25243a0ed37718e85e250e1a0f';

@ProviderFor(listPayrollCashAccounts)
final listPayrollCashAccountsProvider = ListPayrollCashAccountsProvider._();

final class ListPayrollCashAccountsProvider
    extends
        $FunctionalProvider<
          ListPayrollCashAccounts,
          ListPayrollCashAccounts,
          ListPayrollCashAccounts
        >
    with $Provider<ListPayrollCashAccounts> {
  ListPayrollCashAccountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listPayrollCashAccountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listPayrollCashAccountsHash();

  @$internal
  @override
  $ProviderElement<ListPayrollCashAccounts> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ListPayrollCashAccounts create(Ref ref) {
    return listPayrollCashAccounts(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListPayrollCashAccounts value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListPayrollCashAccounts>(value),
    );
  }
}

String _$listPayrollCashAccountsHash() =>
    r'f23050acb8ea5792d2b0bf1efb855fec7bc0a43a';

@ProviderFor(getPayrollWeekConvention)
final getPayrollWeekConventionProvider = GetPayrollWeekConventionProvider._();

final class GetPayrollWeekConventionProvider
    extends
        $FunctionalProvider<
          GetPayrollWeekConvention,
          GetPayrollWeekConvention,
          GetPayrollWeekConvention
        >
    with $Provider<GetPayrollWeekConvention> {
  GetPayrollWeekConventionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getPayrollWeekConventionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getPayrollWeekConventionHash();

  @$internal
  @override
  $ProviderElement<GetPayrollWeekConvention> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetPayrollWeekConvention create(Ref ref) {
    return getPayrollWeekConvention(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetPayrollWeekConvention value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetPayrollWeekConvention>(value),
    );
  }
}

String _$getPayrollWeekConventionHash() =>
    r'0fba6e3859384628e72a8b14f139987ff862995d';

@ProviderFor(exportPayrollRunPdf)
final exportPayrollRunPdfProvider = ExportPayrollRunPdfProvider._();

final class ExportPayrollRunPdfProvider
    extends
        $FunctionalProvider<
          ExportPayrollRunPdf,
          ExportPayrollRunPdf,
          ExportPayrollRunPdf
        >
    with $Provider<ExportPayrollRunPdf> {
  ExportPayrollRunPdfProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exportPayrollRunPdfProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exportPayrollRunPdfHash();

  @$internal
  @override
  $ProviderElement<ExportPayrollRunPdf> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExportPayrollRunPdf create(Ref ref) {
    return exportPayrollRunPdf(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExportPayrollRunPdf value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExportPayrollRunPdf>(value),
    );
  }
}

String _$exportPayrollRunPdfHash() =>
    r'0824a7be8970f76e513b325482e8bd947ee1c474';

/// The run PDF saved on the device through the shared F14 downloader.

@ProviderFor(payrollRunFileRepository)
final payrollRunFileRepositoryProvider = PayrollRunFileRepositoryProvider._();

/// The run PDF saved on the device through the shared F14 downloader.

final class PayrollRunFileRepositoryProvider
    extends
        $FunctionalProvider<
          PayrollRunFileRepository,
          PayrollRunFileRepository,
          PayrollRunFileRepository
        >
    with $Provider<PayrollRunFileRepository> {
  /// The run PDF saved on the device through the shared F14 downloader.
  PayrollRunFileRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'payrollRunFileRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payrollRunFileRepositoryHash();

  @$internal
  @override
  $ProviderElement<PayrollRunFileRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PayrollRunFileRepository create(Ref ref) {
    return payrollRunFileRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PayrollRunFileRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PayrollRunFileRepository>(value),
    );
  }
}

String _$payrollRunFileRepositoryHash() =>
    r'1be402314e69bb26fa1d514356bc3a6ba0670867';

@ProviderFor(downloadPayrollRunPdf)
final downloadPayrollRunPdfProvider = DownloadPayrollRunPdfProvider._();

final class DownloadPayrollRunPdfProvider
    extends
        $FunctionalProvider<
          DownloadPayrollRunPdf,
          DownloadPayrollRunPdf,
          DownloadPayrollRunPdf
        >
    with $Provider<DownloadPayrollRunPdf> {
  DownloadPayrollRunPdfProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'downloadPayrollRunPdfProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$downloadPayrollRunPdfHash();

  @$internal
  @override
  $ProviderElement<DownloadPayrollRunPdf> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DownloadPayrollRunPdf create(Ref ref) {
    return downloadPayrollRunPdf(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DownloadPayrollRunPdf value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DownloadPayrollRunPdf>(value),
    );
  }
}

String _$downloadPayrollRunPdfHash() =>
    r'69ce2d0c0b26eee7bcd78732756c1f910c760b86';
