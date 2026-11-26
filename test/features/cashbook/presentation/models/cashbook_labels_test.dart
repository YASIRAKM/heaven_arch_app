import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_kind_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_direction_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_filter.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_labels.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_tab.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

void main() {
  test('every direction, kind, filter and tab has a non-empty label', () {
    for (final value in CashDirectionView.values) {
      expect(value.label, isNotEmpty);
    }
    for (final value in CashAccountKindView.values) {
      expect(value.label, isNotEmpty);
    }
    for (final value in CashbookFilter.values) {
      expect(value.label, isNotEmpty);
    }
    for (final value in CashbookTab.values) {
      expect(value.label, isNotEmpty);
    }
  });

  test('reconciliation badge pairs text with tone', () {
    expect(
      reconciliationBadge(isReconciled: true),
      (label: 'Reconciled', tone: StatusTone.success),
    );
    expect(
      reconciliationBadge(isReconciled: false),
      (label: 'Unreconciled', tone: StatusTone.warning),
    );
  });

  test('inactive accounts read Inactive even when default', () {
    expect(
      accountStatusBadge(isActive: false, isDefault: true).label,
      'Inactive',
    );
    expect(
      accountStatusBadge(isActive: true, isDefault: true).label,
      'Active · default',
    );
  });
}
