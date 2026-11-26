// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(settlementRemoteDataSource)
final settlementRemoteDataSourceProvider =
    SettlementRemoteDataSourceProvider._();

final class SettlementRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          SettlementRemoteDataSource,
          SettlementRemoteDataSource,
          SettlementRemoteDataSource
        >
    with $Provider<SettlementRemoteDataSource> {
  SettlementRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settlementRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settlementRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<SettlementRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SettlementRemoteDataSource create(Ref ref) {
    return settlementRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettlementRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettlementRemoteDataSource>(value),
    );
  }
}

String _$settlementRemoteDataSourceHash() =>
    r'eba6d711a4a3274b8fca38264284beee52bace68';

@ProviderFor(settlementRepository)
final settlementRepositoryProvider = SettlementRepositoryProvider._();

final class SettlementRepositoryProvider
    extends
        $FunctionalProvider<
          SettlementRepository,
          SettlementRepository,
          SettlementRepository
        >
    with $Provider<SettlementRepository> {
  SettlementRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settlementRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settlementRepositoryHash();

  @$internal
  @override
  $ProviderElement<SettlementRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SettlementRepository create(Ref ref) {
    return settlementRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettlementRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettlementRepository>(value),
    );
  }
}

String _$settlementRepositoryHash() =>
    r'21427b1f594a4ae643438e675b7b1b32907d15dc';

@ProviderFor(getFullSettlementPreview)
final getFullSettlementPreviewProvider = GetFullSettlementPreviewProvider._();

final class GetFullSettlementPreviewProvider
    extends
        $FunctionalProvider<
          GetSettlementPreview,
          GetSettlementPreview,
          GetSettlementPreview
        >
    with $Provider<GetSettlementPreview> {
  GetFullSettlementPreviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getFullSettlementPreviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getFullSettlementPreviewHash();

  @$internal
  @override
  $ProviderElement<GetSettlementPreview> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetSettlementPreview create(Ref ref) {
    return getFullSettlementPreview(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetSettlementPreview value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetSettlementPreview>(value),
    );
  }
}

String _$getFullSettlementPreviewHash() =>
    r'80128b70b50123225becc128a111c1bad5ef3d56';

@ProviderFor(getProjectSettlements)
final getProjectSettlementsProvider = GetProjectSettlementsProvider._();

final class GetProjectSettlementsProvider
    extends
        $FunctionalProvider<
          GetProjectSettlements,
          GetProjectSettlements,
          GetProjectSettlements
        >
    with $Provider<GetProjectSettlements> {
  GetProjectSettlementsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProjectSettlementsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProjectSettlementsHash();

  @$internal
  @override
  $ProviderElement<GetProjectSettlements> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetProjectSettlements create(Ref ref) {
    return getProjectSettlements(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProjectSettlements value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProjectSettlements>(value),
    );
  }
}

String _$getProjectSettlementsHash() =>
    r'697e2f7b2d7a5c0a560008a202fe7d8cf8c80176';

@ProviderFor(createSettlement)
final createSettlementProvider = CreateSettlementProvider._();

final class CreateSettlementProvider
    extends
        $FunctionalProvider<
          CreateSettlement,
          CreateSettlement,
          CreateSettlement
        >
    with $Provider<CreateSettlement> {
  CreateSettlementProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createSettlementProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createSettlementHash();

  @$internal
  @override
  $ProviderElement<CreateSettlement> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CreateSettlement create(Ref ref) {
    return createSettlement(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateSettlement value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateSettlement>(value),
    );
  }
}

String _$createSettlementHash() => r'520db9d10cbb46a81d6bc8cf67fa93f837712860';

@ProviderFor(getSettlement)
final getSettlementProvider = GetSettlementProvider._();

final class GetSettlementProvider
    extends $FunctionalProvider<GetSettlement, GetSettlement, GetSettlement>
    with $Provider<GetSettlement> {
  GetSettlementProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getSettlementProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getSettlementHash();

  @$internal
  @override
  $ProviderElement<GetSettlement> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetSettlement create(Ref ref) {
    return getSettlement(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetSettlement value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetSettlement>(value),
    );
  }
}

String _$getSettlementHash() => r'f502960ea8be81492aa87c7ad923b4ae0819c666';

@ProviderFor(finalizeSettlement)
final finalizeSettlementProvider = FinalizeSettlementProvider._();

final class FinalizeSettlementProvider
    extends
        $FunctionalProvider<
          FinalizeSettlement,
          FinalizeSettlement,
          FinalizeSettlement
        >
    with $Provider<FinalizeSettlement> {
  FinalizeSettlementProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'finalizeSettlementProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$finalizeSettlementHash();

  @$internal
  @override
  $ProviderElement<FinalizeSettlement> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FinalizeSettlement create(Ref ref) {
    return finalizeSettlement(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FinalizeSettlement value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FinalizeSettlement>(value),
    );
  }
}

String _$finalizeSettlementHash() =>
    r'0b744a2e194ab51d3d61d0c7cb5a6ee8303a1c33';

@ProviderFor(settlementCertificateRepository)
final settlementCertificateRepositoryProvider =
    SettlementCertificateRepositoryProvider._();

final class SettlementCertificateRepositoryProvider
    extends
        $FunctionalProvider<
          SettlementCertificateRepository,
          SettlementCertificateRepository,
          SettlementCertificateRepository
        >
    with $Provider<SettlementCertificateRepository> {
  SettlementCertificateRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settlementCertificateRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settlementCertificateRepositoryHash();

  @$internal
  @override
  $ProviderElement<SettlementCertificateRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SettlementCertificateRepository create(Ref ref) {
    return settlementCertificateRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettlementCertificateRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettlementCertificateRepository>(
        value,
      ),
    );
  }
}

String _$settlementCertificateRepositoryHash() =>
    r'6219aea0db3e0c0149b41db6a7729fa1be8c9ac6';

@ProviderFor(downloadSettlementCertificate)
final downloadSettlementCertificateProvider =
    DownloadSettlementCertificateProvider._();

final class DownloadSettlementCertificateProvider
    extends
        $FunctionalProvider<
          DownloadSettlementCertificate,
          DownloadSettlementCertificate,
          DownloadSettlementCertificate
        >
    with $Provider<DownloadSettlementCertificate> {
  DownloadSettlementCertificateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'downloadSettlementCertificateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$downloadSettlementCertificateHash();

  @$internal
  @override
  $ProviderElement<DownloadSettlementCertificate> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DownloadSettlementCertificate create(Ref ref) {
    return downloadSettlementCertificate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DownloadSettlementCertificate value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DownloadSettlementCertificate>(
        value,
      ),
    );
  }
}

String _$downloadSettlementCertificateHash() =>
    r'572df9e306e3f02adca2e2f0f0d501625ab4e3a5';
