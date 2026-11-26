// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fleet_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(fleetRemoteDataSource)
final fleetRemoteDataSourceProvider = FleetRemoteDataSourceProvider._();

final class FleetRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          FleetRemoteDataSource,
          FleetRemoteDataSource,
          FleetRemoteDataSource
        >
    with $Provider<FleetRemoteDataSource> {
  FleetRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fleetRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fleetRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<FleetRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FleetRemoteDataSource create(Ref ref) {
    return fleetRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FleetRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FleetRemoteDataSource>(value),
    );
  }
}

String _$fleetRemoteDataSourceHash() =>
    r'a9c3beb331ec6973c47283f1608a6dddf37c086f';

@ProviderFor(fleetLookupRemoteDataSource)
final fleetLookupRemoteDataSourceProvider =
    FleetLookupRemoteDataSourceProvider._();

final class FleetLookupRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          FleetLookupRemoteDataSource,
          FleetLookupRemoteDataSource,
          FleetLookupRemoteDataSource
        >
    with $Provider<FleetLookupRemoteDataSource> {
  FleetLookupRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fleetLookupRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fleetLookupRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<FleetLookupRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FleetLookupRemoteDataSource create(Ref ref) {
    return fleetLookupRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FleetLookupRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FleetLookupRemoteDataSource>(value),
    );
  }
}

String _$fleetLookupRemoteDataSourceHash() =>
    r'2d8904a67ac3a78be297723a37844355bc5125db';

@ProviderFor(fleetRepository)
final fleetRepositoryProvider = FleetRepositoryProvider._();

final class FleetRepositoryProvider
    extends
        $FunctionalProvider<FleetRepository, FleetRepository, FleetRepository>
    with $Provider<FleetRepository> {
  FleetRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fleetRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fleetRepositoryHash();

  @$internal
  @override
  $ProviderElement<FleetRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FleetRepository create(Ref ref) {
    return fleetRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FleetRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FleetRepository>(value),
    );
  }
}

String _$fleetRepositoryHash() => r'85ddff21ca33aa6929cdd518c8c3bb4b1389386b';

@ProviderFor(fleetLookupRepository)
final fleetLookupRepositoryProvider = FleetLookupRepositoryProvider._();

final class FleetLookupRepositoryProvider
    extends
        $FunctionalProvider<
          FleetLookupRepository,
          FleetLookupRepository,
          FleetLookupRepository
        >
    with $Provider<FleetLookupRepository> {
  FleetLookupRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fleetLookupRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fleetLookupRepositoryHash();

  @$internal
  @override
  $ProviderElement<FleetLookupRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FleetLookupRepository create(Ref ref) {
    return fleetLookupRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FleetLookupRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FleetLookupRepository>(value),
    );
  }
}

String _$fleetLookupRepositoryHash() =>
    r'd60b9fee514a5126eb15860b62ef24def45c046f';

@ProviderFor(getVehicles)
final getVehiclesProvider = GetVehiclesProvider._();

final class GetVehiclesProvider
    extends $FunctionalProvider<GetVehicles, GetVehicles, GetVehicles>
    with $Provider<GetVehicles> {
  GetVehiclesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getVehiclesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getVehiclesHash();

  @$internal
  @override
  $ProviderElement<GetVehicles> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetVehicles create(Ref ref) {
    return getVehicles(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetVehicles value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetVehicles>(value),
    );
  }
}

String _$getVehiclesHash() => r'b6f48e093dbeb88f3ee7cdd895c987fb67d37edd';

@ProviderFor(getVehicle)
final getVehicleProvider = GetVehicleProvider._();

final class GetVehicleProvider
    extends $FunctionalProvider<GetVehicle, GetVehicle, GetVehicle>
    with $Provider<GetVehicle> {
  GetVehicleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getVehicleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getVehicleHash();

  @$internal
  @override
  $ProviderElement<GetVehicle> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetVehicle create(Ref ref) {
    return getVehicle(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetVehicle value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetVehicle>(value),
    );
  }
}

String _$getVehicleHash() => r'b5dc0f6c9b41b3bb2004ec63fdbcf00961dbdd8b';

@ProviderFor(createVehicle)
final createVehicleProvider = CreateVehicleProvider._();

final class CreateVehicleProvider
    extends $FunctionalProvider<CreateVehicle, CreateVehicle, CreateVehicle>
    with $Provider<CreateVehicle> {
  CreateVehicleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createVehicleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createVehicleHash();

  @$internal
  @override
  $ProviderElement<CreateVehicle> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CreateVehicle create(Ref ref) {
    return createVehicle(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateVehicle value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateVehicle>(value),
    );
  }
}

String _$createVehicleHash() => r'419d2bc6b6e760d554f68419bb6eac662825be44';

@ProviderFor(updateVehicle)
final updateVehicleProvider = UpdateVehicleProvider._();

final class UpdateVehicleProvider
    extends $FunctionalProvider<UpdateVehicle, UpdateVehicle, UpdateVehicle>
    with $Provider<UpdateVehicle> {
  UpdateVehicleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateVehicleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateVehicleHash();

  @$internal
  @override
  $ProviderElement<UpdateVehicle> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UpdateVehicle create(Ref ref) {
    return updateVehicle(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateVehicle value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateVehicle>(value),
    );
  }
}

String _$updateVehicleHash() => r'60cba6c1b5e11e262da42f768d5cb8dda17084a4';

@ProviderFor(getVehicleLedger)
final getVehicleLedgerProvider = GetVehicleLedgerProvider._();

final class GetVehicleLedgerProvider
    extends
        $FunctionalProvider<
          GetVehicleLedger,
          GetVehicleLedger,
          GetVehicleLedger
        >
    with $Provider<GetVehicleLedger> {
  GetVehicleLedgerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getVehicleLedgerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getVehicleLedgerHash();

  @$internal
  @override
  $ProviderElement<GetVehicleLedger> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetVehicleLedger create(Ref ref) {
    return getVehicleLedger(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetVehicleLedger value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetVehicleLedger>(value),
    );
  }
}

String _$getVehicleLedgerHash() => r'c772dbe21fdb3ed72967ee23170e9294b20dcd46';

@ProviderFor(getFleetReport)
final getFleetReportProvider = GetFleetReportProvider._();

final class GetFleetReportProvider
    extends $FunctionalProvider<GetFleetReport, GetFleetReport, GetFleetReport>
    with $Provider<GetFleetReport> {
  GetFleetReportProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getFleetReportProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getFleetReportHash();

  @$internal
  @override
  $ProviderElement<GetFleetReport> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetFleetReport create(Ref ref) {
    return getFleetReport(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetFleetReport value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetFleetReport>(value),
    );
  }
}

String _$getFleetReportHash() => r'cdc4c42c349c1e54d0fee6b33f972b46a95c2b4a';

@ProviderFor(recordVehicleTransaction)
final recordVehicleTransactionProvider = RecordVehicleTransactionProvider._();

final class RecordVehicleTransactionProvider
    extends
        $FunctionalProvider<
          RecordVehicleTransaction,
          RecordVehicleTransaction,
          RecordVehicleTransaction
        >
    with $Provider<RecordVehicleTransaction> {
  RecordVehicleTransactionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordVehicleTransactionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordVehicleTransactionHash();

  @$internal
  @override
  $ProviderElement<RecordVehicleTransaction> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RecordVehicleTransaction create(Ref ref) {
    return recordVehicleTransaction(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecordVehicleTransaction value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecordVehicleTransaction>(value),
    );
  }
}

String _$recordVehicleTransactionHash() =>
    r'a9235d583e806a036578fc2e7dee4f2d7d6f326d';

@ProviderFor(correctVehicleTransaction)
final correctVehicleTransactionProvider = CorrectVehicleTransactionProvider._();

final class CorrectVehicleTransactionProvider
    extends
        $FunctionalProvider<
          CorrectVehicleTransaction,
          CorrectVehicleTransaction,
          CorrectVehicleTransaction
        >
    with $Provider<CorrectVehicleTransaction> {
  CorrectVehicleTransactionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'correctVehicleTransactionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$correctVehicleTransactionHash();

  @$internal
  @override
  $ProviderElement<CorrectVehicleTransaction> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CorrectVehicleTransaction create(Ref ref) {
    return correctVehicleTransaction(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CorrectVehicleTransaction value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CorrectVehicleTransaction>(value),
    );
  }
}

String _$correctVehicleTransactionHash() =>
    r'2594b9900b29241c06c81835d28d37c04762121c';

@ProviderFor(voidVehicleTransaction)
final voidVehicleTransactionProvider = VoidVehicleTransactionProvider._();

final class VoidVehicleTransactionProvider
    extends
        $FunctionalProvider<
          VoidVehicleTransaction,
          VoidVehicleTransaction,
          VoidVehicleTransaction
        >
    with $Provider<VoidVehicleTransaction> {
  VoidVehicleTransactionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'voidVehicleTransactionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$voidVehicleTransactionHash();

  @$internal
  @override
  $ProviderElement<VoidVehicleTransaction> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VoidVehicleTransaction create(Ref ref) {
    return voidVehicleTransaction(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VoidVehicleTransaction value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VoidVehicleTransaction>(value),
    );
  }
}

String _$voidVehicleTransactionHash() =>
    r'd8d744bbf6cc12b9fa79a211eb795e00a9b8f3f6';

@ProviderFor(getFleetProjectOptions)
final getFleetProjectOptionsProvider = GetFleetProjectOptionsProvider._();

final class GetFleetProjectOptionsProvider
    extends
        $FunctionalProvider<
          GetFleetProjectOptions,
          GetFleetProjectOptions,
          GetFleetProjectOptions
        >
    with $Provider<GetFleetProjectOptions> {
  GetFleetProjectOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getFleetProjectOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getFleetProjectOptionsHash();

  @$internal
  @override
  $ProviderElement<GetFleetProjectOptions> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetFleetProjectOptions create(Ref ref) {
    return getFleetProjectOptions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetFleetProjectOptions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetFleetProjectOptions>(value),
    );
  }
}

String _$getFleetProjectOptionsHash() =>
    r'01ace86c74ac06901773e97d500d2d9624f4f32b';

@ProviderFor(getFleetCashAccountOptions)
final getFleetCashAccountOptionsProvider =
    GetFleetCashAccountOptionsProvider._();

final class GetFleetCashAccountOptionsProvider
    extends
        $FunctionalProvider<
          GetFleetCashAccountOptions,
          GetFleetCashAccountOptions,
          GetFleetCashAccountOptions
        >
    with $Provider<GetFleetCashAccountOptions> {
  GetFleetCashAccountOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getFleetCashAccountOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getFleetCashAccountOptionsHash();

  @$internal
  @override
  $ProviderElement<GetFleetCashAccountOptions> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetFleetCashAccountOptions create(Ref ref) {
    return getFleetCashAccountOptions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetFleetCashAccountOptions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetFleetCashAccountOptions>(value),
    );
  }
}

String _$getFleetCashAccountOptionsHash() =>
    r'25c81170eeacb1b829f663fcb3a83be8c0d7e504';
