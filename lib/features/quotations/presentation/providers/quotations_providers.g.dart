// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotations_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(quotationsRemoteDataSource)
final quotationsRemoteDataSourceProvider =
    QuotationsRemoteDataSourceProvider._();

final class QuotationsRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          QuotationsRemoteDataSource,
          QuotationsRemoteDataSource,
          QuotationsRemoteDataSource
        >
    with $Provider<QuotationsRemoteDataSource> {
  QuotationsRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quotationsRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quotationsRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<QuotationsRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  QuotationsRemoteDataSource create(Ref ref) {
    return quotationsRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuotationsRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuotationsRemoteDataSource>(value),
    );
  }
}

String _$quotationsRemoteDataSourceHash() =>
    r'ceffd7c1aa5e13688eaf630eae679c45a513ce2f';

@ProviderFor(quotationsRepository)
final quotationsRepositoryProvider = QuotationsRepositoryProvider._();

final class QuotationsRepositoryProvider
    extends
        $FunctionalProvider<
          QuotationsRepository,
          QuotationsRepository,
          QuotationsRepository
        >
    with $Provider<QuotationsRepository> {
  QuotationsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quotationsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quotationsRepositoryHash();

  @$internal
  @override
  $ProviderElement<QuotationsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  QuotationsRepository create(Ref ref) {
    return quotationsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuotationsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuotationsRepository>(value),
    );
  }
}

String _$quotationsRepositoryHash() =>
    r'88996fabd6f98979efc69cf7f7ba3ce0b734e496';

@ProviderFor(getProjectQuotations)
final getProjectQuotationsProvider = GetProjectQuotationsProvider._();

final class GetProjectQuotationsProvider
    extends
        $FunctionalProvider<
          GetProjectQuotations,
          GetProjectQuotations,
          GetProjectQuotations
        >
    with $Provider<GetProjectQuotations> {
  GetProjectQuotationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProjectQuotationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProjectQuotationsHash();

  @$internal
  @override
  $ProviderElement<GetProjectQuotations> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetProjectQuotations create(Ref ref) {
    return getProjectQuotations(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProjectQuotations value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProjectQuotations>(value),
    );
  }
}

String _$getProjectQuotationsHash() =>
    r'6c8edc66039aa145e9ccf0d54b7d145b8dab468c';

@ProviderFor(getQuotation)
final getQuotationProvider = GetQuotationProvider._();

final class GetQuotationProvider
    extends $FunctionalProvider<GetQuotation, GetQuotation, GetQuotation>
    with $Provider<GetQuotation> {
  GetQuotationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getQuotationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getQuotationHash();

  @$internal
  @override
  $ProviderElement<GetQuotation> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetQuotation create(Ref ref) {
    return getQuotation(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetQuotation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetQuotation>(value),
    );
  }
}

String _$getQuotationHash() => r'5c11a3c83fc9b4e88bfb0592409b6cf40c433267';

@ProviderFor(getQuotationTemplates)
final getQuotationTemplatesProvider = GetQuotationTemplatesProvider._();

final class GetQuotationTemplatesProvider
    extends
        $FunctionalProvider<
          GetQuotationTemplates,
          GetQuotationTemplates,
          GetQuotationTemplates
        >
    with $Provider<GetQuotationTemplates> {
  GetQuotationTemplatesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getQuotationTemplatesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getQuotationTemplatesHash();

  @$internal
  @override
  $ProviderElement<GetQuotationTemplates> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetQuotationTemplates create(Ref ref) {
    return getQuotationTemplates(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetQuotationTemplates value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetQuotationTemplates>(value),
    );
  }
}

String _$getQuotationTemplatesHash() =>
    r'bfcb7651c7d3f4dd5f423614376db1e215802ce8';

@ProviderFor(searchQuotationProjects)
final searchQuotationProjectsProvider = SearchQuotationProjectsProvider._();

final class SearchQuotationProjectsProvider
    extends
        $FunctionalProvider<
          SearchQuotationProjects,
          SearchQuotationProjects,
          SearchQuotationProjects
        >
    with $Provider<SearchQuotationProjects> {
  SearchQuotationProjectsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchQuotationProjectsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchQuotationProjectsHash();

  @$internal
  @override
  $ProviderElement<SearchQuotationProjects> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SearchQuotationProjects create(Ref ref) {
    return searchQuotationProjects(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SearchQuotationProjects value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SearchQuotationProjects>(value),
    );
  }
}

String _$searchQuotationProjectsHash() =>
    r'0b715f0e46d3b7499278d6b4b6eb726c02f1d275';

@ProviderFor(getQuotationProject)
final getQuotationProjectProvider = GetQuotationProjectProvider._();

final class GetQuotationProjectProvider
    extends
        $FunctionalProvider<
          GetQuotationProject,
          GetQuotationProject,
          GetQuotationProject
        >
    with $Provider<GetQuotationProject> {
  GetQuotationProjectProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getQuotationProjectProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getQuotationProjectHash();

  @$internal
  @override
  $ProviderElement<GetQuotationProject> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetQuotationProject create(Ref ref) {
    return getQuotationProject(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetQuotationProject value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetQuotationProject>(value),
    );
  }
}

String _$getQuotationProjectHash() =>
    r'ba2d0ab2dc15ef3d49f4ce7f3438d9b703157cc9';

@ProviderFor(createQuotation)
final createQuotationProvider = CreateQuotationProvider._();

final class CreateQuotationProvider
    extends
        $FunctionalProvider<CreateQuotation, CreateQuotation, CreateQuotation>
    with $Provider<CreateQuotation> {
  CreateQuotationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createQuotationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createQuotationHash();

  @$internal
  @override
  $ProviderElement<CreateQuotation> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CreateQuotation create(Ref ref) {
    return createQuotation(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateQuotation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateQuotation>(value),
    );
  }
}

String _$createQuotationHash() => r'799bf8b20d0eb9144f535203a0808e64791e6017';

@ProviderFor(updateQuotation)
final updateQuotationProvider = UpdateQuotationProvider._();

final class UpdateQuotationProvider
    extends
        $FunctionalProvider<UpdateQuotation, UpdateQuotation, UpdateQuotation>
    with $Provider<UpdateQuotation> {
  UpdateQuotationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateQuotationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateQuotationHash();

  @$internal
  @override
  $ProviderElement<UpdateQuotation> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UpdateQuotation create(Ref ref) {
    return updateQuotation(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateQuotation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateQuotation>(value),
    );
  }
}

String _$updateQuotationHash() => r'f1053e04cd31ba5fdcc70b8735929891a3c37016';

@ProviderFor(submitQuotation)
final submitQuotationProvider = SubmitQuotationProvider._();

final class SubmitQuotationProvider
    extends
        $FunctionalProvider<SubmitQuotation, SubmitQuotation, SubmitQuotation>
    with $Provider<SubmitQuotation> {
  SubmitQuotationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'submitQuotationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$submitQuotationHash();

  @$internal
  @override
  $ProviderElement<SubmitQuotation> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SubmitQuotation create(Ref ref) {
    return submitQuotation(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SubmitQuotation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SubmitQuotation>(value),
    );
  }
}

String _$submitQuotationHash() => r'0684adda547e6c0a64f6ab2a2a26459054da5658';

@ProviderFor(approveQuotation)
final approveQuotationProvider = ApproveQuotationProvider._();

final class ApproveQuotationProvider
    extends
        $FunctionalProvider<
          ApproveQuotation,
          ApproveQuotation,
          ApproveQuotation
        >
    with $Provider<ApproveQuotation> {
  ApproveQuotationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'approveQuotationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$approveQuotationHash();

  @$internal
  @override
  $ProviderElement<ApproveQuotation> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ApproveQuotation create(Ref ref) {
    return approveQuotation(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApproveQuotation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApproveQuotation>(value),
    );
  }
}

String _$approveQuotationHash() => r'9a9dd4cd594f7c27b32358c2ab7172d27e3297c9';

@ProviderFor(rejectQuotation)
final rejectQuotationProvider = RejectQuotationProvider._();

final class RejectQuotationProvider
    extends
        $FunctionalProvider<RejectQuotation, RejectQuotation, RejectQuotation>
    with $Provider<RejectQuotation> {
  RejectQuotationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rejectQuotationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rejectQuotationHash();

  @$internal
  @override
  $ProviderElement<RejectQuotation> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RejectQuotation create(Ref ref) {
    return rejectQuotation(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RejectQuotation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RejectQuotation>(value),
    );
  }
}

String _$rejectQuotationHash() => r'c06d32d95e9dfb8adb1276263a389a341e55ea3d';

@ProviderFor(reviseQuotation)
final reviseQuotationProvider = ReviseQuotationProvider._();

final class ReviseQuotationProvider
    extends
        $FunctionalProvider<ReviseQuotation, ReviseQuotation, ReviseQuotation>
    with $Provider<ReviseQuotation> {
  ReviseQuotationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviseQuotationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviseQuotationHash();

  @$internal
  @override
  $ProviderElement<ReviseQuotation> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReviseQuotation create(Ref ref) {
    return reviseQuotation(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReviseQuotation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReviseQuotation>(value),
    );
  }
}

String _$reviseQuotationHash() => r'1cc9bb777f520424a54ac7d2026610ae838d881d';

/// The quotation PDF saved on the device through the shared F14 downloader.

@ProviderFor(quotationFileRepository)
final quotationFileRepositoryProvider = QuotationFileRepositoryProvider._();

/// The quotation PDF saved on the device through the shared F14 downloader.

final class QuotationFileRepositoryProvider
    extends
        $FunctionalProvider<
          QuotationFileRepository,
          QuotationFileRepository,
          QuotationFileRepository
        >
    with $Provider<QuotationFileRepository> {
  /// The quotation PDF saved on the device through the shared F14 downloader.
  QuotationFileRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quotationFileRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quotationFileRepositoryHash();

  @$internal
  @override
  $ProviderElement<QuotationFileRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  QuotationFileRepository create(Ref ref) {
    return quotationFileRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuotationFileRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuotationFileRepository>(value),
    );
  }
}

String _$quotationFileRepositoryHash() =>
    r'390e8160b79721b4632ba541f226742573a5f496';

@ProviderFor(downloadQuotationPdf)
final downloadQuotationPdfProvider = DownloadQuotationPdfProvider._();

final class DownloadQuotationPdfProvider
    extends
        $FunctionalProvider<
          DownloadQuotationPdf,
          DownloadQuotationPdf,
          DownloadQuotationPdf
        >
    with $Provider<DownloadQuotationPdf> {
  DownloadQuotationPdfProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'downloadQuotationPdfProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$downloadQuotationPdfHash();

  @$internal
  @override
  $ProviderElement<DownloadQuotationPdf> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DownloadQuotationPdf create(Ref ref) {
    return downloadQuotationPdf(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DownloadQuotationPdf value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DownloadQuotationPdf>(value),
    );
  }
}

String _$downloadQuotationPdfHash() =>
    r'0e33f244fbfc915a90c9e4631c6fc9aa70328937';
