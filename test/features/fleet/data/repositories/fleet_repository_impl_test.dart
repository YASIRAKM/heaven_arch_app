import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/fleet/data/datasources/fleet_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/fleet/data/datasources/fleet_remote_data_source.dart';
import 'package:heavens_architecture/features/fleet/data/models/vehicle_model.dart';
import 'package:heavens_architecture/features/fleet/data/models/vehicle_transaction_model.dart';
import 'package:heavens_architecture/features/fleet/data/repositories/fleet_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/fleet/data/repositories/fleet_repository_impl.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/fleet_fixtures.dart';

class _MockRemote extends Mock implements FleetRemoteDataSource {}

class _MockLookupRemote extends Mock implements FleetLookupRemoteDataSource {}

void main() {
  late _MockRemote remote;
  late FleetRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(const VehicleListQuery());
    registerFallbackValue(vehicleDraft);
    registerFallbackValue(const VehicleLedgerQuery(vehicleId: vehicleId));
    registerFallbackValue(const FleetPeriod());
    registerFallbackValue(
      RecordVehicleTransactionParams(vehicleId: vehicleId, draft: expenseDraft),
    );
    registerFallbackValue(
      CorrectVehicleTransactionParams(
        vehicleId: vehicleId,
        transactionId: 't',
        draft: expenseDraft,
      ),
    );
    registerFallbackValue(
      const VoidVehicleTransactionParams(
        vehicleId: vehicleId,
        transactionId: 't',
      ),
    );
  });

  setUp(() {
    remote = _MockRemote();
    repository = FleetRepositoryImpl(remote);
  });

  ServerException serverError(String code, int status) => ServerException(
    'Server said no',
    statusCode: status,
    code: code,
    traceId: 'trace-1',
  );

  group('success maps the model to the entity', () {
    test('getVehicles returns the page of entities', () async {
      when(() => remote.getVehicles(any())).thenAnswer(
        (_) async => Paged(
          items: [VehicleModel.fromJson(vehicleJson())],
          page: 1,
          pageSize: 25,
          totalCount: 1,
          totalPages: 1,
        ),
      );

      final result = await repository.getVehicles(const VehicleListQuery());

      final page = result.getRight().toNullable()!;
      expect(page.items.single.id, vehicleId);
      expect(page.totalCount, 1);
    });

    test('getVehicle returns the entity', () async {
      when(
        () => remote.getVehicle(vehicleId),
      ).thenAnswer((_) async => VehicleModel.fromJson(vehicleJson()));

      final result = await repository.getVehicle(vehicleId);

      expect(result.getRight().toNullable()?.name, 'Tata 407');
    });

    test('updateVehicle passes the id and draft', () async {
      when(
        () => remote.updateVehicle(vehicleId, vehicleDraft),
      ).thenAnswer((_) async => VehicleModel.fromJson(vehicleJson()));

      final result = await repository.updateVehicle(
        const UpdateVehicleParams(vehicleId: vehicleId, draft: vehicleDraft),
      );

      expect(result.isRight(), isTrue);
    });

    test('recordTransaction returns the saved entry', () async {
      when(() => remote.recordTransaction(any())).thenAnswer(
        (_) async => VehicleTransactionModel.fromJson(fuelTransactionJson()),
      );

      final result = await repository.recordTransaction(
        RecordVehicleTransactionParams(
          vehicleId: vehicleId,
          draft: expenseDraft,
        ),
      );

      final entry = result.getRight().toNullable()!;
      expect(entry.id, fuelEntry.id);
      expect(entry.amount, fuelEntry.amount);
      expect(entry.projectId, fuelEntry.projectId);
    });

    test('getVehicleLedger returns the ledger', () async {
      when(
        () => remote.getVehicleLedger(any()),
      ).thenAnswer((_) async => tataLedger);

      final result = await repository.getVehicleLedger(
        const VehicleLedgerQuery(vehicleId: vehicleId),
      );

      expect(result.getRight().toNullable(), tataLedger);
    });

    test('voidTransaction returns Right on success', () async {
      when(() => remote.voidTransaction(any())).thenAnswer((_) async {});

      final result = await repository.voidTransaction(
        const VoidVehicleTransactionParams(
          vehicleId: vehicleId,
          transactionId: 't',
          reason: 'Duplicate',
        ),
      );

      expect(result.isRight(), isTrue);
    });
  });

  group('exceptions map to failures', () {
    test('NOT_FOUND becomes NotFoundFailure', () async {
      when(
        () => remote.getVehicle(any()),
      ).thenThrow(serverError(ApiErrorCodes.notFound, 404));

      final result = await repository.getVehicle(vehicleId);

      expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
    });

    test('FORBIDDEN becomes ForbiddenFailure', () async {
      when(
        () => remote.getVehicles(any()),
      ).thenThrow(serverError(ApiErrorCodes.forbidden, 403));

      final result = await repository.getVehicles(const VehicleListQuery());

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });

    test('DUPLICATE_RECORD on create becomes ConflictFailure', () async {
      when(
        () => remote.createVehicle(any()),
      ).thenThrow(serverError(ApiErrorCodes.duplicateRecord, 409));

      final result = await repository.createVehicle(vehicleDraft);

      final failure = result.getLeft().toNullable();
      expect(failure, isA<ConflictFailure>());
      expect((failure! as ConflictFailure).code, ApiErrorCodes.duplicateRecord);
    });

    test('VALIDATION_ERROR keeps the field errors', () async {
      when(() => remote.recordTransaction(any())).thenThrow(
        const ServerException(
          'One or more fields are invalid.',
          statusCode: 400,
          code: ApiErrorCodes.validation,
          fields: {
            'category': ['Income transactions use the Income category.'],
          },
        ),
      );

      final result = await repository.recordTransaction(
        RecordVehicleTransactionParams(
          vehicleId: vehicleId,
          draft: expenseDraft,
        ),
      );

      final failure = result.getLeft().toNullable()! as ValidationFailure;
      expect(failure.fields.keys, ['category']);
    });

    test('PROJECT_CLOSED becomes InvalidStateFailure', () async {
      when(
        () => remote.correctTransaction(any()),
      ).thenThrow(serverError(ApiErrorCodes.projectClosed, 409));

      final result = await repository.correctTransaction(
        CorrectVehicleTransactionParams(
          vehicleId: vehicleId,
          transactionId: 't',
          draft: expenseDraft,
        ),
      );

      expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    });

    test('IDEMPOTENCY_CONFLICT becomes ConflictFailure', () async {
      when(
        () => remote.recordTransaction(any()),
      ).thenThrow(serverError(ApiErrorCodes.idempotencyConflict, 409));

      final result = await repository.recordTransaction(
        RecordVehicleTransactionParams(
          vehicleId: vehicleId,
          draft: expenseDraft,
        ),
      );

      final failure = result.getLeft().toNullable()! as ConflictFailure;
      expect(failure.code, ApiErrorCodes.idempotencyConflict);
    });

    test('RATE_LIMITED becomes RateLimitedFailure', () async {
      when(
        () => remote.getFleetReport(any()),
      ).thenThrow(serverError(ApiErrorCodes.rateLimited, 429));

      final result = await repository.getFleetReport(const FleetPeriod());

      expect(result.getLeft().toNullable(), isA<RateLimitedFailure>());
    });

    test('NetworkException becomes NetworkFailure', () async {
      when(
        () => remote.voidTransaction(any()),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.voidTransaction(
        const VoidVehicleTransactionParams(
          vehicleId: vehicleId,
          transactionId: 't',
        ),
      );

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });
  });

  group('FleetLookupRepositoryImpl', () {
    late _MockLookupRemote lookup;
    late FleetLookupRepositoryImpl lookupRepository;

    setUp(() {
      lookup = _MockLookupRemote();
      lookupRepository = FleetLookupRepositoryImpl(lookup);
    });

    test('returns the project options', () async {
      when(
        () => lookup.getProjectOptions(),
      ).thenAnswer((_) async => [projectOption]);

      final result = await lookupRepository.getProjectOptions();

      expect(result.getRight().toNullable(), [projectOption]);
    });

    test('maps FORBIDDEN on cash accounts to ForbiddenFailure', () async {
      when(
        () => lookup.getCashAccountOptions(),
      ).thenThrow(serverError(ApiErrorCodes.forbidden, 403));

      final result = await lookupRepository.getCashAccountOptions();

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });
  });
}
