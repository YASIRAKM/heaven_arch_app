import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_direction_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_movement_links.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';

void main() {
  const transferSource = 'tr-1';
  final transferOut = sampleEntry(id: 'out', sourceId: transferSource);
  final transferIn = sampleEntry(
    id: 'in',
    sourceId: transferSource,
    direction: CashDirection.inflow,
    accountName: 'Cash in hand',
  );
  final payment = sampleEntry(
    id: 'pay',
    sourceType: CashSourceTypes.vendorPayment,
    sourceId: 'vp-1',
  ).copyWith(isReversed: true);
  final paymentReversal = sampleEntry(
    id: 'pay-rev',
    sourceType: CashSourceTypes.vendorPayment,
    sourceId: 'vp-1',
    direction: CashDirection.inflow,
  ).copyWith(reversesEntryId: 'pay');
  final unrelated = sampleEntry(
    id: 'other',
    sourceType: CashSourceTypes.manualEntry,
    sourceId: 'm-1',
  );

  group('linkedCashMovements', () {
    test('links the two legs of a transfer by their shared source id', () {
      final links = linkedCashMovements(transferOut, [
        transferOut,
        transferIn,
        unrelated,
      ]);

      expect(links, hasLength(1));
      expect(links.single.id, 'in');
      expect(links.single.relation, CashMovementRelation.transferLeg);
      expect(links.single.direction, CashDirectionView.inflow);
      expect(links.single.accountName, 'Cash in hand');
    });

    test('links an original payment movement to its reversal', () {
      final links = linkedCashMovements(payment, [payment, paymentReversal]);

      expect(links.single.id, 'pay-rev');
      expect(links.single.relation, CashMovementRelation.reversal);
    });

    test('links a reversal back to the entry it reverses', () {
      final links = linkedCashMovements(paymentReversal, [
        payment,
        paymentReversal,
      ]);

      expect(links.single.id, 'pay');
      expect(links.single.relation, CashMovementRelation.reversedEntry);
    });

    test('does not list a reversal of a sibling under the same source', () {
      final inReversal = sampleEntry(
        id: 'in-rev',
        sourceId: transferSource,
      ).copyWith(reversesEntryId: 'in');

      final links = linkedCashMovements(transferOut, [
        transferOut,
        transferIn,
        inReversal,
      ]);

      expect([for (final l in links) l.id], ['in']);
    });

    test('is empty when nothing else in the period shares an id', () {
      expect(linkedCashMovements(unrelated, [unrelated, transferOut]), isEmpty);
    });
  });

  group('handoffCashMovement', () {
    test('prefers the original movement over its reversal', () {
      final match = handoffCashMovement(
        [paymentReversal, payment],
        sourceType: CashSourceTypes.vendorPayment,
        sourceId: 'vp-1',
      );

      expect(match?.id, 'pay');
    });

    test('falls back to the reversal when only it is in the period', () {
      final match = handoffCashMovement(
        [paymentReversal],
        sourceType: CashSourceTypes.vendorPayment,
        sourceId: 'vp-1',
      );

      expect(match?.id, 'pay-rev');
    });

    test('needs both the source type and the source id to match', () {
      final match = handoffCashMovement(
        [payment],
        sourceType: CashSourceTypes.payrollPayment,
        sourceId: 'vp-1',
      );

      expect(match, isNull);
    });
  });
}
