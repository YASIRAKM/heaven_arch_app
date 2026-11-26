import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_direction_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_labels.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_filter.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_status_view.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

import '../../fixtures/settlement_fixtures.dart';

void main() {
  test('every enum value has a non-empty label', () {
    for (final v in SettlementStatusView.values) {
      expect(v.label, isNotEmpty);
    }
    for (final v in SettlementDirectionView.values) {
      expect(v.label, isNotEmpty);
    }
    for (final v in SettlementProjectStatusView.values) {
      expect(v.label, isNotEmpty);
    }
    for (final v in SettlementProjectFilter.values) {
      expect(v.label, isNotEmpty);
    }
  });

  test('draft reads as warning, finalized as success', () {
    expect(SettlementStatusView.draft.tone, StatusTone.warning);
    expect(SettlementStatusView.finalized.tone, StatusTone.success);
    expect(SettlementStatusView.superseded.tone, StatusTone.neutral);
  });

  test('display number falls back for a preview and an unnumbered draft', () {
    expect(settlement().displayNumber, 'ST-2026-0004');
    expect(settlement(id: null).displayNumber, 'Live preview');
    expect(settlement(id: null).isPreview, isTrue);
  });
}
