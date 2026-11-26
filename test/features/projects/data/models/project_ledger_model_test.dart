import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/projects/data/models/project_ledger_model.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

import '../../fixtures/projects_fixtures.dart';

void main() {
  group('ProjectLedgerModel', () {
    test('parses the ledger with server running balances', () {
      final ledger = ProjectLedgerModel.fromJson(ledgerJson()).toEntity();

      expect(ledger, sampleLedger());
    });

    test('round-trips through toJson with date-only entry dates', () {
      final json = ProjectLedgerModel.fromJson(ledgerJson()).toJson();

      expect(ProjectLedgerModel.fromJson(json).toEntity(), sampleLedger());
      final entry = (json['entries']! as List).first as Map<String, dynamic>;
      expect(entry['entryDate'], '2026-10-26');
    });

    test('maps unknown direction and kind to unknown', () {
      final json = ledgerJson()
        ..['entries'] = [ledgerEntryJson(direction: 'Sideways', kind: 'Gift')];

      final entry = ProjectLedgerModel.fromJson(json).toEntity().entries.single;

      expect(entry.direction, LedgerDirection.unknown);
      expect(entry.kind, ProjectLedgerKind.unknown);
    });
  });
}
