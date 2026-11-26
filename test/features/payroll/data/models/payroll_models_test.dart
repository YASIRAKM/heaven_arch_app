import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_deduction_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_lookup_models.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_payment_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_request_models.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_run_detail_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_run_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_wire.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';

import '../../fixtures/payroll_payloads.dart';
import '../../payroll_test_data.dart';

void main() {
  group('PayrollRunModel', () {
    test('reads a real payload into an entity', () {
      final run = PayrollRunModel.fromJson(runJson()).toEntity();
      expect(run.id, '7f2559c3-3f4a-4d00-a924-f0e60029e0fb');
      expect(run.weekStart, DateTime.utc(2023, 2, 6));
      expect(run.weekEnd, DateTime.utc(2023, 2, 12));
      expect(run.status, PayrollRunStatus.draft);
      expect(run.totalNetPay, Decimal.parse('1740'));
      expect(run.totalOtPay, Decimal.parse('640'));
      expect(run.generatedAtUtc.isUtc, isTrue);
      expect(run.approvedAtUtc, isNull);
      expect(run.notes, 'Postman run');
    });

    test('reads integer and fractional amounts exactly', () {
      expect(
        PayrollRunModel.fromJson(runJson(totalNetPay: 118)).totalNetPay,
        Decimal.parse('118'),
      );
      expect(
        PayrollRunModel.fromJson(
          runJson(totalNetPay: 1234.57),
        ).totalNetPay,
        Decimal.parse('1234.57'),
      );
    });

    test('maps an unknown status to unknown', () {
      final run = PayrollRunModel.fromJson(
        runJson(status: 'Archived'),
      ).toEntity();
      expect(run.status, PayrollRunStatus.unknown);
    });

    test('round-trips through toJson', () {
      final model = PayrollRunModel.fromJson(runJson(status: 'Approved'));
      expect(PayrollRunModel.fromJson(model.toJson()), model);
      expect(model.toJson()['weekStart'], '2023-02-06');
    });
  });

  group('PayrollPaymentModel', () {
    test('reads a pending line with its allocation', () {
      final p = PayrollPaymentModel.fromJson(paymentJson()).toEntity();
      expect(p.wageType, PayrollWageType.daily);
      expect(p.status, PayrollPaymentStatus.pending);
      expect(p.payableUnits, Decimal.parse('2.5'));
      expect(p.netPay, Decimal.parse('1740'));
      expect(p.paymentMode, isNull);
      expect(p.paidDate, isNull);
      expect(p.attendanceIds, hasLength(2));
      expect(p.allocations.single.projectId, isNotNull);
      expect(p.allocations.single.amount, Decimal.parse('2890'));
    });

    test('reads a paid line', () {
      final p = PayrollPaymentModel.fromJson(
        paymentJson(status: 'Paid', paymentMode: 'Upi', paidDate: '2023-02-09'),
      ).toEntity();
      expect(p.status, PayrollPaymentStatus.paid);
      expect(p.paymentMode, PayrollPaymentMode.upi);
      expect(p.paidDate, DateTime.utc(2023, 2, 9));
      expect(p.paymentReference, 'UPI-1793039277');
    });

    test('round-trips through toJson', () {
      final model = PayrollPaymentModel.fromJson(paymentJson());
      expect(PayrollPaymentModel.fromJson(model.toJson()), model);
    });
  });

  test('PayrollRunDetailModel reads the run and its payments', () {
    final detail = PayrollRunDetailModel.fromJson(runDetailJson()).toEntity();
    expect(detail.run.paymentCount, 1);
    expect(detail.payments.single.employeeName, 'Imran Khan');
  });

  group('PayrollDeductionModel', () {
    test('reads an integer amount and a 7-digit fraction timestamp', () {
      final d = PayrollDeductionModel.fromJson(deductionJson()).toEntity();
      expect(d.amount, Decimal.parse('150'));
      expect(d.deductionDate, DateTime.utc(2023, 2, 7));
      expect(d.createdAtUtc.isUtc, isTrue);
      expect(d.isApplied, isFalse);
    });

    test('knows when it is applied to a payment', () {
      final d = PayrollDeductionModel.fromJson(
        deductionJson(appliedToPaymentId: 'p1'),
      ).toEntity();
      expect(d.isApplied, isTrue);
    });

    test('round-trips through toJson', () {
      final model = PayrollDeductionModel.fromJson(deductionJson());
      expect(PayrollDeductionModel.fromJson(model.toJson()), model);
    });
  });

  test('lookup models ignore fields they do not need', () {
    final employee = PayrollEmployeeOptionModel.fromJson(
      employeeJson(),
    ).toEntity();
    expect(employee.fullName, 'Imran Khan');
    expect(employee.role, 'Mason / Driver');
    final account = PayrollCashAccountModel.fromJson(
      cashAccountJson(),
    ).toEntity();
    expect(account.name, 'Cash in hand');
    expect(account.isDefault, isTrue);
  });

  group('requests', () {
    test('generate sends a date-only week and one employee', () {
      final json = GeneratePayrollRequestModel.fromParams(
        GeneratePayrollParams(
          weekStart: DateTime.utc(2023, 2, 6),
          employeeIds: const ['ab913b79-4a03-46b4-adb9-29f54ca66588'],
          notes: 'Postman run',
          idempotencyKey: testKey,
        ),
      ).toJson();
      expect(json, {
        'weekStart': '2023-02-06',
        'employeeIds': ['ab913b79-4a03-46b4-adb9-29f54ca66588'],
        'notes': 'Postman run',
      });
    });

    test('generate sends null for every employee', () {
      final json = GeneratePayrollRequestModel.fromParams(
        GeneratePayrollParams(
          weekStart: DateTime.utc(2023, 2, 6),
          employeeIds: const [],
          idempotencyKey: testKey,
        ),
      ).toJson();
      expect(json['employeeIds'], isNull);
      expect(json.containsKey('employeeIds'), isTrue);
    });

    test('mark paid sends PascalCase mode and nullable defaults', () {
      final json = MarkPaidRequestModel.fromParams(
        MarkPayrollPaymentPaidParams(
          paymentId: 'p1',
          paidDate: DateTime.utc(2023, 2, 9),
          mode: PayrollPaymentMode.upi,
          cashAccountId: '44444444-4444-4444-8444-444444444441',
          paymentReference: 'UPI-1793039277',
          idempotencyKey: testKey,
        ),
      ).toJson();
      expect(json, {
        'mode': 'Upi',
        'paidDate': '2023-02-09',
        'cashAccountId': '44444444-4444-4444-8444-444444444441',
        'paymentReference': 'UPI-1793039277',
      });
    });

    test('mark paid keeps server defaults as nulls', () {
      final json = MarkPaidRequestModel.fromParams(
        MarkPayrollPaymentPaidParams(
          paymentId: 'p1',
          mode: PayrollPaymentMode.cash,
          idempotencyKey: testKey,
        ),
      ).toJson();
      expect(json['paidDate'], isNull);
      expect(json['cashAccountId'], isNull);
    });

    test('deduction sends the amount as a JSON number', () {
      final json = PayrollDeductionRequestModel.fromInput(
        PayrollDeductionInput(
          employeeId: 'ab913b79-4a03-46b4-adb9-29f54ca66588',
          deductionDate: DateTime.utc(2023, 2, 7),
          amount: Decimal.parse('100'),
          reason: 'Damaged tool',
          isApproved: true,
        ),
      ).toJson();
      expect(json, {
        'employeeId': 'ab913b79-4a03-46b4-adb9-29f54ca66588',
        'deductionDate': '2023-02-07',
        'amount': 100,
        'reason': 'Damaged tool',
        'isApproved': true,
      });
      expect(json['amount'], isA<num>());
    });

    test('cancel sends the reason', () {
      expect(const CancelPaymentRequestModel(reason: 'Left').toJson(), {
        'reason': 'Left',
      });
    });
  });

  group('PayrollWire', () {
    test('never sends an unknown payment mode', () {
      expect(
        () => PayrollWire.paymentModeToWire(PayrollPaymentMode.unknown),
        throwsArgumentError,
      );
    });

    test('maps every run status filter', () {
      expect(
        PayrollWire.runStatusToWire(PayrollRunStatus.approved),
        'Approved',
      );
      expect(PayrollWire.runStatusToWire(PayrollRunStatus.unknown), isNull);
    });

    test('reads the week convention', () {
      expect(PayrollWire.weekDay('Sunday'), PayrollWeekDay.sunday);
      expect(PayrollWire.weekDay(0), PayrollWeekDay.unknown);
    });
  });
}
