import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';

import '../../fixtures/advances_fixtures.dart';

// The states follow `EmployeeService.CancelAdvanceAsync` and
// `PayrollService` (generate links, mark paid recovers, cancel unlinks).
void main() {
  group('EmployeeAdvance.isCancellable', () {
    test('is true for an open advance not in a payroll payment', () {
      expect(sampleAdvance().isCancellable, isTrue);
    });

    test('is false once payroll links it, although it is still open', () {
      expect(
        sampleAdvance(recoveredInPaymentId: 'pay-1').isCancellable,
        isFalse,
      );
    });

    test('is false for recovered and cancelled advances', () {
      expect(
        sampleAdvance(
          status: AdvanceStatus.recovered,
          recoveredInPaymentId: 'pay-1',
        ).isCancellable,
        isFalse,
      );
      expect(
        sampleAdvance(status: AdvanceStatus.cancelled).isCancellable,
        isFalse,
      );
    });

    test('is false for an unknown status', () {
      expect(
        sampleAdvance(status: AdvanceStatus.unknown).isCancellable,
        isFalse,
      );
    });
  });

  group('EmployeeAdvance.isInPendingPayroll', () {
    test('is true only for an open advance linked to a payment', () {
      expect(
        sampleAdvance(recoveredInPaymentId: 'pay-1').isInPendingPayroll,
        isTrue,
      );
      expect(sampleAdvance().isInPendingPayroll, isFalse);
      expect(
        sampleAdvance(
          status: AdvanceStatus.recovered,
          recoveredInPaymentId: 'pay-1',
        ).isInPendingPayroll,
        isFalse,
      );
    });
  });
}
