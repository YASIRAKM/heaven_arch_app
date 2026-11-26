// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(auditRemoteDataSource)
final auditRemoteDataSourceProvider = AuditRemoteDataSourceProvider._();

final class AuditRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          AuditRemoteDataSource,
          AuditRemoteDataSource,
          AuditRemoteDataSource
        >
    with $Provider<AuditRemoteDataSource> {
  AuditRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'auditRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$auditRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<AuditRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuditRemoteDataSource create(Ref ref) {
    return auditRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuditRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuditRemoteDataSource>(value),
    );
  }
}

String _$auditRemoteDataSourceHash() =>
    r'2a24a42c034cc3e4076e2815684dc8dc15917cd6';

@ProviderFor(auditRepository)
final auditRepositoryProvider = AuditRepositoryProvider._();

final class AuditRepositoryProvider
    extends
        $FunctionalProvider<AuditRepository, AuditRepository, AuditRepository>
    with $Provider<AuditRepository> {
  AuditRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'auditRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$auditRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuditRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuditRepository create(Ref ref) {
    return auditRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuditRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuditRepository>(value),
    );
  }
}

String _$auditRepositoryHash() => r'a4090f21ab77d3947f4e07e7e29918c35e772ee7';

@ProviderFor(getAuditEvents)
final getAuditEventsProvider = GetAuditEventsProvider._();

final class GetAuditEventsProvider
    extends $FunctionalProvider<GetAuditEvents, GetAuditEvents, GetAuditEvents>
    with $Provider<GetAuditEvents> {
  GetAuditEventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getAuditEventsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getAuditEventsHash();

  @$internal
  @override
  $ProviderElement<GetAuditEvents> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetAuditEvents create(Ref ref) {
    return getAuditEvents(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetAuditEvents value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetAuditEvents>(value),
    );
  }
}

String _$getAuditEventsHash() => r'f199c389be2ad54194e916a98c18262cd2a53286';

/// For other features' "History" sections, through `app/di` bindings.

@ProviderFor(getRecordHistory)
final getRecordHistoryProvider = GetRecordHistoryProvider._();

/// For other features' "History" sections, through `app/di` bindings.

final class GetRecordHistoryProvider
    extends
        $FunctionalProvider<
          GetRecordHistory,
          GetRecordHistory,
          GetRecordHistory
        >
    with $Provider<GetRecordHistory> {
  /// For other features' "History" sections, through `app/di` bindings.
  GetRecordHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getRecordHistoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getRecordHistoryHash();

  @$internal
  @override
  $ProviderElement<GetRecordHistory> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetRecordHistory create(Ref ref) {
    return getRecordHistory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetRecordHistory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetRecordHistory>(value),
    );
  }
}

String _$getRecordHistoryHash() => r'a6f4dfd4ca03d7c756ad59ee2caac39839cb5cc8';
