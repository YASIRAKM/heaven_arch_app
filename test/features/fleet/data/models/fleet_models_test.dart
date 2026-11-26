import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_report_model.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_request_models.dart';
import 'package:heavens_architecture/features/fleet/data/models/vehicle_ledger_model.dart';
import 'package:heavens_architecture/features/fleet/data/models/vehicle_model.dart';
import 'package:heavens_architecture/features/fleet/data/models/vehicle_transaction_model.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';

import '../../fixtures/fleet_fixtures.dart';

void main() {
  group('VehicleModel', () {
    test('reads a real payload into the entity', () {
      final vehicle = VehicleModel.fromJson(vehicleJson()).toEntity();

      expect(vehicle, tata);
    });

    test('round-trips through toJson', () {
      final json = VehicleModel.fromJson(vehicleJson()).toJson();

      expect(VehicleModel.fromJson(json).toEntity(), tata);
      expect(json['ownership'], 'Owned');
      expect(json.containsKey('operatorName'), isTrue);
    });

    test('maps an unknown enum value to unknown', () {
      final json = vehicleJson()
        ..['status'] = 'Scrapped'
        ..['ownership'] = 'Borrowed';

      final vehicle = VehicleModel.fromJson(json).toEntity();

      expect(vehicle.status, VehicleStatus.unknown);
      expect(vehicle.ownership, VehicleOwnership.unknown);
    });

    test('throws ServerException when a required field is missing', () {
      final json = vehicleJson()..remove('registrationNumber');

      expect(
        () => VehicleModel.fromJson(json),
        throwsA(isA<ServerException>()),
      );
    });
  });

  group('VehicleTransactionModel', () {
    test('reads 12000 and 2600.0 as exact decimals', () {
      final income = VehicleTransactionModel.fromJson(
        incomeTransactionJson(),
      ).toEntity();
      final fuel = VehicleTransactionModel.fromJson(
        fuelTransactionJson(),
      ).toEntity();

      expect(income.amount, Decimal.parse('12000'));
      expect(fuel.amount, Decimal.parse('2600'));
      expect(income.category, VehicleTransactionCategory.income);
      expect(fuel.category, VehicleTransactionCategory.fuel);
      expect(fuel.transactionDate, DateTime.utc(2026, 10, 20));
    });

    test('round-trips with the date as yyyy-MM-dd and money as a number', () {
      final json = VehicleTransactionModel.fromJson(
        fuelTransactionJson(),
      ).toJson();

      expect(json['transactionDate'], '2026-10-20');
      expect(json['amount'], 2600);
      expect(json['category'], 'Fuel');
      expect(
        VehicleTransactionModel.fromJson(json).toEntity().amount,
        Decimal.parse('2600'),
      );
    });

    test('reads every category name the server sends', () {
      for (final (wire, category) in [
        ('DriverBata', VehicleTransactionCategory.driverBata),
        ('PermitFitness', VehicleTransactionCategory.permitFitness),
        ('Toll', VehicleTransactionCategory.toll),
      ]) {
        final json = fuelTransactionJson()..['category'] = wire;

        expect(
          VehicleTransactionModel.fromJson(json).category,
          category,
          reason: wire,
        );
      }
    });
  });

  test('VehicleLedgerModel reads totals, categories and entries', () {
    final ledger = VehicleLedgerModel.fromJson(ledgerJson());

    expect(ledger, tataLedger.copyWith(transactions: ledger.transactions));
    expect(ledger.transactions.first.status, RecordStatus.voided);
    expect(ledger.margin, Decimal.parse('9400'));
  });

  test('FleetReportModel reads the range from meta and the totals', () {
    final report = FleetReportModel.fromJson(reportJson());

    expect(report.from, DateTime.utc(2026, 10));
    expect(report.rows, hasLength(2));
    expect(report.totalMargin, Decimal.parse('51650'));
    expect(report.rows.last, fleetReport.rows.single);
  });

  group('FleetRequestModels', () {
    test('vehicle matches the VehicleRequest example', () {
      expect(FleetRequestModels.vehicle(vehicleDraft), {
        'name': 'Tata 407',
        'vehicleType': 'Truck',
        'registrationNumber': 'KA1793039277',
        'model': 'Tata 407 Gold SFC',
        'ownership': 'Owned',
        'operatorEmployeeId': 'ab913b79-4a03-46b4-adb9-29f54ca66588',
        'operatorName': null,
        'status': 'Active',
        'notes': null,
      });
    });

    test('transaction matches the VehicleTransactionRequest example', () {
      expect(FleetRequestModels.transaction(expenseDraft), {
        'transactionDate': '2026-10-20',
        'direction': 'Expense',
        'category': 'Fuel',
        'amount': 2600,
        'projectId': '70b27364-8028-4379-9020-30ca5a48c4ce',
        'attachmentId': null,
        'cashAccountId': '44444444-4444-4444-8444-444444444441',
        'mode': 'Cash',
        'description': 'Diesel (corrected)',
      });
    });
  });
}
