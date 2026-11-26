import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/settlement/data/models/settlement_model.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';

import '../../fixtures/settlement_domain_fixtures.dart';

void main() {
  test('reads the preview payload with null id and exact decimals', () {
    final preview = SettlementModel.fromJson(previewJson()).toEntity();

    expect(preview, samplePreview());
    expect(preview.isPreview, isTrue);
    expect(preview.materialCostNet, d('30336.99'));
  });

  test('reads the finalized payload with certificate and UTC times', () {
    final finalized = SettlementModel.fromJson(finalizedJson()).toEntity();

    expect(finalized, sampleFinalized());
    expect(finalized.finalizedAtUtc!.isUtc, isTrue);
  });

  test('round-trips through toJson', () {
    final json = SettlementModel(sampleFinalized()).toJson();

    expect(SettlementModel.fromJson(json).toEntity(), sampleFinalized());
    expect(json['status'], 'Finalized');
    expect(json['direction'], 'Receivable');
  });

  test('maps unknown enum values to unknown', () {
    final json = {...previewJson(), 'status': 'Archived', 'direction': 'X'};

    final s = SettlementModel.fromJson(json).toEntity();

    expect(s.status, SettlementStatus.unknown);
    expect(s.direction, SettlementDirection.unknown);
  });

  test('throws ServerException when a figure is missing', () {
    final json = previewJson()..remove('netAmount');

    expect(
      () => SettlementModel.fromJson(json),
      throwsA(isA<ServerException>()),
    );
  });

  test('create request writes a date-only date and blank notes as null', () {
    expect(
      CreateSettlementRequestModel(
        CreateSettlementDraft(
          settlementDate: DateTime.utc(2026, 10, 31),
          notes: '  ',
        ),
      ).toJson(),
      {'settlementDate': '2026-10-31', 'notes': null},
    );
  });
}
