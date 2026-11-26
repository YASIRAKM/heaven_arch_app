import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/projects/data/models/project_records_model.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

import '../../fixtures/projects_fixtures.dart';

void main() {
  group('ProjectQuotationModel', () {
    test('parses and round-trips a QuotationSummaryDto', () {
      final model = ProjectQuotationModel.fromJson(quotationJson());

      expect(model.toEntity().quotationNumber, 'QT-0012');
      expect(model.toEntity().grandTotal, d('656200'));
      expect(model.toEntity().status, QuotationStatus.approved);
      expect(
        ProjectQuotationModel.fromJson(model.toJson()).toEntity(),
        model.toEntity(),
      );
    });
  });

  group('ProjectBillModel', () {
    test('parses and round-trips a material bill row', () {
      final model = ProjectBillModel.fromJson(billJson());

      expect(model.toEntity().netAfterReturns, d('640000'));
      expect(model.toEntity().status, MaterialBillStatus.posted);
      expect(
        ProjectBillModel.fromJson(model.toJson()).toEntity(),
        model.toEntity(),
      );
    });
  });

  group('ProjectSettlementModel', () {
    test('parses a saved settlement', () {
      final settlement = ProjectSettlementModel.fromJson(
        settlementJson(),
      ).toEntity();

      expect(settlement.id, 'st-1');
      expect(settlement.direction, SettlementDirection.receivable);
      expect(settlement.netAmount, d('940000'));
    });

    test('parses a preview, which has no id or number', () {
      final preview = ProjectSettlementModel.fromJson(
        settlementJson(id: null),
      ).toEntity();

      expect(preview.id, isNull);
      expect(preview.settlementNumber, isNull);
      expect(
        ProjectSettlementModel.fromJson(
          ProjectSettlementModel(preview).toJson(),
        ).toEntity(),
        preview,
      );
    });
  });
}
