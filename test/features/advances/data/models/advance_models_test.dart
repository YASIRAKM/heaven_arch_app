import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/advances/data/models/advance_models.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';

import '../../fixtures/advances_fixtures.dart';

void main() {
  group('ClientAdvanceModel', () {
    test('parses a ClientAdvanceDto', () {
      expect(
        ClientAdvanceModel.fromJson(clientAdvanceJson()).toEntity(),
        sampleReceipt(),
      );
    });

    test('keeps paise exactly from decimal-point numbers', () {
      final receipt = ClientAdvanceModel.fromJson(
        clientAdvanceJson(amount: 200000.0),
      ).toEntity();
      final paise = ClientAdvanceModel.fromJson(
        clientAdvanceJson(amount: 1234.56),
      ).toEntity();

      expect(receipt.amount, d('200000'));
      expect(paise.amount, d('1234.56'));
    });

    test('maps Voided and falls back to unknown for new values', () {
      final voided = ClientAdvanceModel.fromJson(
        clientAdvanceJson(status: 'Voided', mode: 'Upi'),
      ).toEntity();
      final future = ClientAdvanceModel.fromJson(
        clientAdvanceJson(status: 'Disputed', mode: 'Crypto'),
      ).toEntity();

      expect(voided.status, RecordStatus.voided);
      expect(voided.mode, PaymentMode.upi);
      expect(future.status, RecordStatus.unknown);
      expect(future.mode, PaymentMode.unknown);
    });

    test('round-trips through toJson', () {
      final json = ClientAdvanceModel.fromJson(clientAdvanceJson()).toJson();

      expect(ClientAdvanceModel.fromJson(json).toEntity(), sampleReceipt());
      expect(json['receivedDate'], '2026-10-26');
      expect(json['mode'], 'Bank');
    });

    test('throws ServerException when the amount is missing', () {
      final json = clientAdvanceJson()..remove('amount');

      expect(
        () => ClientAdvanceModel.fromJson(json),
        throwsA(isA<ServerException>()),
      );
    });
  });

  group('ClientAdvanceRequestModel', () {
    test('serializes every key with trimmed text and blank as null', () {
      expect(ClientAdvanceRequestModel(sampleReceiptDraft()).toJson(), {
        'receivedDate': '2026-10-26',
        'amount': 800000.5,
        'mode': 'Upi',
        'cashAccountId': null,
        'reference': 'RC-105',
        'notes': null,
      });
    });
  });

  group('EmployeeAdvanceModel', () {
    test('parses and round-trips an EmployeeAdvanceDto', () {
      final model = EmployeeAdvanceModel.fromJson(employeeAdvanceJson());

      expect(model.toEntity(), sampleAdvance());
      expect(
        EmployeeAdvanceModel.fromJson(model.toJson()).toEntity(),
        sampleAdvance(),
      );
    });

    test('maps Recovered and Cancelled', () {
      final recovered = EmployeeAdvanceModel.fromJson(
        employeeAdvanceJson(status: 'Recovered', recoveredInPaymentId: 'pay-1'),
      ).toEntity();
      final unknown = EmployeeAdvanceModel.fromJson(
        employeeAdvanceJson(status: 'Written off'),
      ).toEntity();

      expect(recovered.status, AdvanceStatus.recovered);
      expect(recovered.isCancellable, isFalse);
      expect(unknown.status, AdvanceStatus.unknown);
    });
  });

  group('EmployeeAdvanceRequestModel', () {
    test('serializes EmployeeAdvanceRequest with no mode or reference', () {
      expect(EmployeeAdvanceRequestModel(sampleAdvanceDraft()).toJson(), {
        'advanceDate': '2026-10-21',
        'amount': 8000,
        'reason': 'Family function',
        'cashAccountId': accountId,
      });
    });
  });

  group('EmployeeAdvance.isCancellable', () {
    test('is true only for an open, unrecovered advance', () {
      expect(sampleAdvance().isCancellable, isTrue);
      expect(
        sampleAdvance(recoveredInPaymentId: 'pay-1').isCancellable,
        isFalse,
      );
      expect(
        sampleAdvance(status: AdvanceStatus.cancelled).isCancellable,
        isFalse,
      );
    });
  });
}
