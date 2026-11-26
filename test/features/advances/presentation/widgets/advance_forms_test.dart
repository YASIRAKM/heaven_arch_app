import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_forms.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';

import '../../fixtures/advances_fixtures.dart';

void main() {
  group('AdvanceFormFields', () {
    test('mirror the server limits', () {
      expect(AdvanceFormFields.amount.required, isTrue);
      expect(AdvanceFormFields.amount.rule, NumberRule.positive);
      expect(AdvanceFormFields.reference.maxLength, 200);
      expect(AdvanceFormFields.notes.maxLength, 1000);
      expect(AdvanceFormFields.reason.maxLength, 300);
      expect(AdvanceFormFields.cancelReason.required, isTrue);
      expect(AdvanceFormFields.cancelReason.maxLength, 300);
    });

    test('the amount takes at most two decimals, like Money.Round', () {
      final pattern = RecordFormValidators.numberInputPattern(
        AdvanceFormFields.amount,
      );

      expect(AdvanceFormFields.amount.scale, 2);
      expect(pattern.hasMatch('200000.50'), isTrue);
      expect(pattern.hasMatch('100.005'), isFalse);
      expect(pattern.hasMatch('-5'), isFalse);
    });

    test('a zero or negative amount fails the positive rule', () {
      expect(
        RecordFormValidators.number(AdvanceFormFields.amount, '0'),
        RecordFormValidators.positiveMessage,
      );
      expect(
        RecordFormValidators.number(AdvanceFormFields.amount, '0.01'),
        isNull,
      );
    });

    test('a blank cancel reason is refused', () {
      expect(
        RecordFormValidators.textArea(AdvanceFormFields.cancelReason, '   '),
        RecordFormValidators.requiredMessage,
      );
    });

    test('the employee advance form has no method or reference', () {
      final keys = AdvanceFormFields.employeeAdvance(
        const [],
      ).map((f) => f.key);

      expect(keys, isNot(contains('mode')));
      expect(keys, isNot(contains('reference')));
      expect(keys, contains('advanceDate'));
    });

    test('clientDraftOf builds the request from the form', () {
      final values =
          AdvanceFormFields.initialClientReceipt(
                partyLabel: 'Northstar Homes · Greenfield Residence',
                today: DateTime(2026, 10, 26, 23, 30),
              )
              .set(AdvanceFormFields.amount, d('800000'))
              .set(
                AdvanceFormFields.mode,
                PaymentMode.cheque,
              );

      final draft = AdvanceFormFields.clientDraftOf(values);

      expect(draft.amount, d('800000'));
      expect(draft.mode, PaymentMode.cheque);
      expect(draft.receivedDate, DateTime.utc(2026, 10, 26));
      expect(draft.cashAccountId, isNull);
    });

    test('employeeDraftOf picks the chosen account', () {
      final values =
          AdvanceFormFields.initialEmployeeAdvance(
                partyLabel: 'Ravi Kumar',
                today: DateTime(2026, 10, 21),
              )
              .set(AdvanceFormFields.amount, d('8000'))
              .set(AdvanceFormFields.account(const [sampleAccount]), accountId);

      final draft = AdvanceFormFields.employeeDraftOf(values);

      expect(draft.cashAccountId, accountId);
      expect(draft.advanceDate, DateTime.utc(2026, 10, 21));
    });
  });

  group('AdvanceFlow', () {
    test('reads its slug and defaults to client receipts', () {
      expect(AdvanceFlow.fromSlug('employee'), AdvanceFlow.employee);
      expect(AdvanceFlow.fromSlug('client'), AdvanceFlow.client);
      expect(AdvanceFlow.fromSlug(null), AdvanceFlow.client);
      expect(AdvanceFlow.fromSlug('other'), AdvanceFlow.client);
    });
  });
}
