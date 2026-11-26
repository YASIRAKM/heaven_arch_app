import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/reopen_project_form.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/start_settlement_form.dart';

import '../../fixtures/settlement_fixtures.dart';

void main() {
  test('start settlement locks the inherited project and client', () {
    final form = StartSettlementForm();

    final values = form.initialValues(
      project: settlementProjects.first,
      today: DateTime(2026, 11, 11, 22),
    );

    expect(StartSettlementForm.project.readOnly, isTrue);
    expect(StartSettlementForm.client.readOnly, isTrue);
    expect(values.get(StartSettlementForm.project), 'Villa - Whitefield');
    expect(values.get(StartSettlementForm.client), 'Mr. Rahul Sharma');
    expect(values.get(form.settlementDate), DateTime.utc(2026, 11, 11));
  });

  test('start settlement mirrors CreateSettlementRequest', () {
    final keys = [for (final f in StartSettlementForm().fields) f.key];

    expect(keys, containsAll(['settlementDate', 'notes']));
    expect(StartSettlementForm.notes.maxLength, 2000);
    expect(StartSettlementForm().settlementDate.required, isFalse);
  });

  test('reopen requires a reason of at most 500 characters', () {
    expect(ReopenProjectForm.reason.key, 'reason');
    expect(ReopenProjectForm.reason.required, isTrue);
    expect(ReopenProjectForm.reason.maxLength, 500);
  });
}
