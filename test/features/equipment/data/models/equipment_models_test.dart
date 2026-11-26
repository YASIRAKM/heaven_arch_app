import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/equipment/data/models/asset_expense_model.dart';
import 'package:heavens_architecture/features/equipment/data/models/asset_expense_request_model.dart';
import 'package:heavens_architecture/features/equipment/data/models/equipment_lookup_option_model.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';

import '../../fixtures/equipment_fixtures.dart';

void main() {
  group('AssetExpenseModel', () {
    test('reads the POST example into the entity', () {
      final entity = AssetExpenseModel.fromJson(overheadJson()).toEntity();

      expect(entity.kind, AssetExpenseKind.overhead);
      expect(entity.amount, d('12000'));
      expect(entity.quantity, d('1'));
      expect(entity.entryDate, DateTime.utc(2026, 10, 5));
      expect(entity.mode, ExpensePaymentMode.bank);
      expect(entity.sourceMode, ExpenseSourceMode.manual);
      expect(entity.paidFromCashAccount, isTrue);
      expect(entity.voidedAtUtc, isNull);
    });

    test('reads 1.0 and 1450.0 as exact decimals and a null mode', () {
      final entity = AssetExpenseModel.fromJson(siteExpenseJson()).toEntity();

      expect(entity.quantity, d('1'));
      expect(entity.amount, d('1450'));
      expect(entity.mode, isNull);
      expect(entity.kind, AssetExpenseKind.siteExpense);
      expect(entity.sourceMode, ExpenseSourceMode.voice);
      expect(entity.projectId, projectId);
    });

    test('round-trips through toJson', () {
      final model = AssetExpenseModel.fromJson(overheadJson());

      final again = AssetExpenseModel.fromJson(model.toJson()).toEntity();

      expect(again, model.toEntity());
      expect(model.toJson()['entryDate'], '2026-10-05');
      expect(model.toJson()['kind'], 'Overhead');
    });

    test('reads a voided record with its time and reason', () {
      final entity = AssetExpenseModel.fromJson({
        ...overheadJson(),
        'status': 'Voided',
        'voidedAtUtc': '2026-10-27T10:00:00Z',
        'voidReason': 'Entered twice',
      }).toEntity();

      expect(entity.isVoided, isTrue);
      expect(entity.voidedAtUtc, DateTime.utc(2026, 10, 27, 10));
      expect(entity.voidReason, 'Entered twice');
    });

    test('maps unknown enum values to unknown', () {
      final entity = AssetExpenseModel.fromJson({
        ...overheadJson(),
        'kind': 'Depreciation',
        'status': 'Archived',
        'mode': 'Crypto',
        'sourceMode': 'Email',
      }).toEntity();

      expect(entity.kind, AssetExpenseKind.unknown);
      expect(entity.status, ExpenseStatus.unknown);
      expect(entity.mode, ExpensePaymentMode.unknown);
      expect(entity.sourceMode, ExpenseSourceMode.unknown);
    });

    test('throws ServerException when a required field is missing', () {
      final json = overheadJson()..remove('amount');

      expect(
        () => AssetExpenseModel.fromJson(json),
        throwsA(isA<ServerException>()),
      );
    });
  });

  group('AssetExpenseRequestModel', () {
    test('matches the AssetExpenseRequest example', () {
      expect(
        AssetExpenseRequestModel.toJson(overheadDraft),
        overheadRequestJson(),
      );
    });

    test('drops the account when the amount is owed to a vendor', () {
      final json = AssetExpenseRequestModel.toJson(
        overheadDraft.copyWith(paidFromCashAccount: false, vendorId: 'v1'),
      );

      expect(json['cashAccountId'], isNull);
      expect(json['paidFromCashAccount'], isFalse);
      expect(json['vendorId'], 'v1');
    });

    test('sends blank optional text as null and trims names', () {
      final json = AssetExpenseRequestModel.toJson(
        overheadDraft.copyWith(name: '  Rent ', notes: '   ', vendorName: ''),
      );

      expect(json['name'], 'Rent');
      expect(json['notes'], isNull);
      expect(json['vendorName'], isNull);
    });
  });

  group('EquipmentLookupOptionModel', () {
    test('reads a vehicle with its registration', () {
      final option = EquipmentLookupOptionModel.vehicle({
        'id': 'v-1',
        'name': 'Tata 407',
        'registrationNumber': 'KA01AB1234',
      });

      expect(option.detail, 'KA01AB1234');
    });

    test('treats an account without isActive false as active', () {
      expect(EquipmentLookupOptionModel.isActiveAccount({'id': 'a'}), isTrue);
      expect(
        EquipmentLookupOptionModel.isActiveAccount({'isActive': false}),
        isFalse,
      );
    });
  });
}
