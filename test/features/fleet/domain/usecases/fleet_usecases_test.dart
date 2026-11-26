import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/fleet_rules.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_lookup_repository.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/correct_vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/create_vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_fleet_cash_account_options.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_fleet_project_options.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_fleet_report.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_vehicle_ledger.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_vehicles.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/record_vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/update_vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/void_vehicle_transaction.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/fleet_fixtures.dart';

class _MockFleetRepository extends Mock implements FleetRepository {}

class _MockLookupRepository extends Mock implements FleetLookupRepository {}

void main() {
  late _MockFleetRepository repository;
  const failure = Failure.notFound(message: 'Vehicle not found');

  setUpAll(() {
    registerFallbackValue(const VehicleListQuery());
    registerFallbackValue(vehicleDraft);
    registerFallbackValue(
      const UpdateVehicleParams(vehicleId: vehicleId, draft: vehicleDraft),
    );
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

  setUp(() => repository = _MockFleetRepository());

  group('reads delegate to the repository and return its result', () {
    test('GetVehicles returns the page', () async {
      when(
        () => repository.getVehicles(any()),
      ).thenAnswer((_) async => Right(vehiclePage()));

      final result = await GetVehicles(repository)(const VehicleListQuery());

      expect(result.getRight().toNullable(), vehiclePage());
    });

    test('GetVehicle returns the failure unchanged', () async {
      when(
        () => repository.getVehicle(vehicleId),
      ).thenAnswer((_) async => const Left(failure));

      final result = await GetVehicle(repository)(vehicleId);

      expect(result.getLeft().toNullable(), failure);
    });

    test('GetVehicleLedger returns the ledger', () async {
      const query = VehicleLedgerQuery(vehicleId: vehicleId);
      when(
        () => repository.getVehicleLedger(query),
      ).thenAnswer((_) async => Right(tataLedger));

      final result = await GetVehicleLedger(repository)(query);

      expect(result.getRight().toNullable(), tataLedger);
    });

    test('GetFleetReport returns the report', () async {
      when(
        () => repository.getFleetReport(const FleetPeriod()),
      ).thenAnswer((_) async => Right(fleetReport));

      final result = await GetFleetReport(repository)(const FleetPeriod());

      expect(result.getRight().toNullable(), fleetReport);
    });

    test('VoidVehicleTransaction passes the reason through', () async {
      const params = VoidVehicleTransactionParams(
        vehicleId: vehicleId,
        transactionId: 't',
        reason: 'Duplicate',
      );
      when(
        () => repository.voidTransaction(params),
      ).thenAnswer((_) async => const Right(null));

      final result = await VoidVehicleTransaction(repository)(params);

      expect(result.isRight(), isTrue);
      verify(() => repository.voidTransaction(params)).called(1);
    });
  });

  group('writes check the mirrored rules first', () {
    test('CreateVehicle sends a valid draft', () async {
      when(
        () => repository.createVehicle(vehicleDraft),
      ).thenAnswer((_) async => Right(tata));

      final result = await CreateVehicle(repository)(vehicleDraft);

      expect(result.getRight().toNullable(), tata);
    });

    test(
      'CreateVehicle rejects a blank name without calling the API',
      () async {
        final result = await CreateVehicle(
          repository,
        )(vehicleDraft.copyWith(name: '  '));

        expect(
          result.getLeft().toNullable(),
          isA<ValidationFailure>().having(
            (f) => f.fields.keys,
            'fields',
            contains('name'),
          ),
        );
        verifyNever(() => repository.createVehicle(any()));
      },
    );

    test('UpdateVehicle returns the repository failure unchanged', () async {
      const params = UpdateVehicleParams(
        vehicleId: vehicleId,
        draft: vehicleDraft,
      );
      const conflict = Failure.conflict(
        message: "Vehicle 'KA1793039277' already exists.",
        code: 'DUPLICATE_RECORD',
      );
      when(
        () => repository.updateVehicle(params),
      ).thenAnswer((_) async => const Left(conflict));

      final result = await UpdateVehicle(repository)(params);

      expect(result.getLeft().toNullable(), conflict);
    });

    test('RecordVehicleTransaction sends the idempotency key', () async {
      final params = RecordVehicleTransactionParams(
        vehicleId: vehicleId,
        draft: expenseDraft,
      );
      when(
        () => repository.recordTransaction(params),
      ).thenAnswer((_) async => Right(fuelEntry));

      final result = await RecordVehicleTransaction(repository)(params);

      expect(result.getRight().toNullable(), fuelEntry);
    });

    test(
      'RecordVehicleTransaction rejects income with a cost category',
      () async {
        final params = RecordVehicleTransactionParams(
          vehicleId: vehicleId,
          draft: expenseDraft.copyWith(
            direction: VehicleTransactionDirection.income,
          ),
        );

        final result = await RecordVehicleTransaction(repository)(params);

        expect(
          result.getLeft().toNullable(),
          isA<ValidationFailure>().having(
            (f) => f.fields['category'],
            'category',
            [FleetRules.incomeCategoryMessage],
          ),
        );
        verifyNever(() => repository.recordTransaction(any()));
      },
    );

    test('CorrectVehicleTransaction delegates a valid draft', () async {
      final params = CorrectVehicleTransactionParams(
        vehicleId: vehicleId,
        transactionId: fuelEntry.id,
        draft: expenseDraft,
      );
      when(
        () => repository.correctTransaction(params),
      ).thenAnswer((_) async => Right(fuelEntry));

      final result = await CorrectVehicleTransaction(repository)(params);

      expect(result.getRight().toNullable(), fuelEntry);
    });
  });

  group('lookups', () {
    late _MockLookupRepository lookups;
    setUp(() => lookups = _MockLookupRepository());

    test('GetFleetProjectOptions returns the projects', () async {
      when(
        () => lookups.getProjectOptions(),
      ).thenAnswer((_) async => const Right([projectOption]));

      final result = await GetFleetProjectOptions(lookups)(const NoParams());

      expect(result.getRight().toNullable(), [projectOption]);
    });

    test('GetFleetCashAccountOptions returns the failure unchanged', () async {
      const forbidden = Failure.forbidden(message: 'Forbidden');
      when(
        () => lookups.getCashAccountOptions(),
      ).thenAnswer((_) async => const Left(forbidden));

      final result = await GetFleetCashAccountOptions(
        lookups,
      )(const NoParams());

      expect(result.getLeft().toNullable(), forbidden);
    });
  });
}
