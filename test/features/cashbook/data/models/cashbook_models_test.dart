import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cash_account_model.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_model.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_request_models.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';

void main() {
  group('CashAccountModel', () {
    test('reads the API payload into the entity', () {
      expect(
        CashAccountModel.fromJson(cashAccountJson()).toEntity(),
        sampleCashAccount(),
      );
    });

    test('round-trips through toJson', () {
      final json = CashAccountModel(sampleBankAccount()).toJson();

      expect(CashAccountModel.fromJson(json).toEntity(), sampleBankAccount());
      expect(json['type'], 'Bank');
      expect(json['openingDate'], '2026-09-01');
    });

    test('maps an unknown account type to unknown', () {
      final json = {...cashAccountJson(), 'type': 'Wallet'};

      expect(
        CashAccountModel.fromJson(json).toEntity().type,
        CashAccountType.unknown,
      );
    });

    test('throws ServerException on a missing field', () {
      final json = cashAccountJson()..remove('currentBalance');

      expect(
        () => CashAccountModel.fromJson(json),
        throwsA(isA<ServerException>()),
      );
    });
  });

  group('CashbookModel', () {
    test('reads the API cashbook with decimals exactly', () {
      final book = CashbookModel.fromJson(cashbookJson()).toEntity();

      expect(book, sampleCashbook());
      expect(book.accounts.single.closing, d('-53549'));
    });

    test('round-trips through toJson', () {
      final json = CashbookModel(sampleCashbook()).toJson();

      expect(CashbookModel.fromJson(json).toEntity(), sampleCashbook());
    });

    test('reads an entry with nulls and an integer amount', () {
      final entry = CashbookEntryModel.fromJson(transferOutJson()).toEntity();

      expect(entry, sampleEntry());
      expect(entry.isReversal, isFalse);
      expect(entry.isReconciled, isFalse);
    });
  });

  group('requests', () {
    test('account request trims the name and writes PascalCase', () {
      final json = CashAccountRequestModel(
        sampleAccountDraft(name: ' Petty cash '),
      ).toJson();

      expect(json, {
        'name': 'Petty cash',
        'type': 'Cash',
        'openingBalance': 1500.5,
        'openingDate': '2026-10-01',
        'isDefault': false,
        'isActive': true,
      });
    });

    test('manual entry request keeps projectId null', () {
      expect(ManualCashEntryRequestModel(sampleEntryDraft()).toJson(), {
        'accountId': bankAccountId,
        'entryDate': '2026-10-07',
        'direction': 'Outflow',
        'amount': 118,
        'description': 'Bank charges',
        'projectId': null,
      });
    });

    test('transfer request sends a blank description as null', () {
      final json = CashTransferRequestModel(
        sampleTransferDraft().copyWith(description: '  '),
      ).toJson();

      expect(json, {
        'fromAccountId': bankAccountId,
        'toAccountId': cashAccountId,
        'transferDate': '2026-10-06',
        'amount': 25000,
        'description': null,
      });
    });

    test('reconcile request', () {
      expect(
        const ReconcileRequestModel(
          entryIds: [transferEntryId],
          reconciled: true,
        ).toJson(),
        {
          'entryIds': [transferEntryId],
          'reconciled': true,
        },
      );
    });
  });
}
