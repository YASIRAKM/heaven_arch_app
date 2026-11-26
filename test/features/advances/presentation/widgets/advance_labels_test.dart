import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_labels.dart';

import '../../fixtures/advances_fixtures.dart';

void main() {
  group('EmployeeAdvanceRecoveryLabel', () {
    test('an open advance with no payment is not recovered yet', () {
      final a = sampleAdvance();

      expect(a.payrollRecovery, 'Not recovered yet');
      expect(a.payrollRecoveryShort, '—');
    });

    test('an open advance in an unpaid payment is not called recovered', () {
      final a = sampleAdvance(recoveredInPaymentId: 'pay-1');

      expect(a.payrollRecovery, 'In a payroll payment that is not yet paid');
      expect(a.payrollRecoveryShort, 'In unpaid payroll');
    });

    test('a recovered advance names the paid payment', () {
      final a = sampleAdvance(
        status: AdvanceStatus.recovered,
        recoveredInPaymentId: 'pay-1',
      );

      expect(a.payrollRecovery, 'Recovered in a paid payroll payment');
      expect(a.payrollRecoveryShort, 'Recovered in payroll');
    });

    test('a cancelled advance was never recovered', () {
      final a = sampleAdvance(status: AdvanceStatus.cancelled);

      expect(a.payrollRecovery, 'Not recovered: cancelled');
      expect(a.payrollRecoveryShort, '—');
    });
  });

  group('AdvanceStatusLabel', () {
    test('labels every status', () {
      expect(AdvanceStatus.open.label, 'Outstanding');
      expect(AdvanceStatus.recovered.label, 'Recovered');
      expect(AdvanceStatus.cancelled.label, 'Cancelled');
      expect(AdvanceStatus.unknown.label, 'Unknown');
    });
  });
}
