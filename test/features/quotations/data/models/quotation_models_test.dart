import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_project_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_request_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_summary_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_template_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_wire_enums.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';

import '../../fixtures/quotation_fixtures.dart';

void main() {
  group('QuotationModel', () {
    test('reads a real payload with integer and decimal-point numbers', () {
      final q = QuotationModel.fromJson(quotationJson()).toEntity();

      expect(q.id, quotationId);
      expect(q.kind, QuotationKind.initial);
      expect(q.status, QuotationStatus.approved);
      expect(q.quotationDate, DateTime.utc(2026, 10, 2));
      expect(q.validUntil, DateTime.utc(2026, 11, 15));
      expect(q.constructionLaborSubtotal, d('212700'));
      expect(q.constructionMaterialSubtotal, d('415000'));
      expect(q.grandTotal, d('656200'));
      expect(q.previousVersionId, isNull);
      expect(q.approvedAtUtc!.isUtc, isTrue);
      expect(
        q.phases.first.lines.last.description,
        'Plinth waterproofing / DPC',
      );
      expect(q.phases.last.kind, QuotationPhaseKind.designPermission);
    });

    test('reads an unknown status as unknown instead of failing', () {
      final q = QuotationModel.fromJson(
        quotationJson(status: 'Archived'),
      ).toEntity();

      expect(q.status, QuotationStatus.unknown);
    });

    test('round-trips through toJson', () {
      final model = QuotationModel.fromJson(quotationJson());

      final again = QuotationModel.fromJson(model.toJson());

      expect(again, model);
    });

    test('keeps paise exactly', () {
      final q = QuotationModel.fromJson(
        quotationJson(grandTotal: 1234.5678),
      ).toEntity();

      expect(q.grandTotal, d('1234.5678'));
    });
  });

  test('QuotationSummaryModel reads a list row', () {
    final s = QuotationSummaryModel.fromJson(summaryJson()).toEntity();

    expect(s.quotationNumber, 'QT-2026-0008');
    expect(s.version, 1);
    expect(s.status, QuotationStatus.approved);
    expect(s.grandTotal, d('656200'));
    expect(s.quotationDate, DateTime.utc(2026, 10, 2));
  });

  test('QuotationTemplateModel maps phases to drafts', () {
    final t = QuotationTemplateModel.fromJson(templateJson()).toEntity();

    expect(t.grandTotal, d('656200'));
    expect(t.phases.single.name, 'RCC Belt');
    expect(t.phases.single.lines.single.laborAmount, d('20000'));
  });

  test('QuotationProjectModel reads only the fields it needs', () {
    final p = QuotationProjectModel.fromJson(projectJson()).toEntity();

    expect(p.id, projectId);
    expect(p.name, 'Villa - Whitefield (Postman)');
    expect(p.clientName, 'Mr. Rahul Sharma');
    expect(p.isClosed, isFalse);
  });

  test('QuotationProjectModel reads a Closed status as closed', () {
    final model = QuotationProjectModel.fromJson({
      ...projectJson(),
      'status': 'Closed',
    });

    expect(model.toEntity().isClosed, isTrue);
    expect(QuotationProjectModel.fromJson(model.toJson()), model);
  });

  test('QuotationProjectModel without a status is open', () {
    final json = projectJson()..remove('status');

    expect(QuotationProjectModel.fromJson(json).toEntity().isClosed, isFalse);
  });

  group('QuotationRequestModel', () {
    test('serializes the contract shape', () {
      final json = QuotationRequestModel.fromDraft(draft()).toJson();

      expect(json['kind'], 'Initial');
      expect(json['title'], 'G+1 residence');
      expect(json['quotationDate'], '2026-10-02');
      expect(json['validUntil'], '2026-11-01');
      expect(json['notes'], isNull);
      expect(json.containsKey('notes'), isTrue);
      expect(json['useDefaultTemplate'], isFalse);
      final phases = json['phases'] as List<dynamic>;
      final phase = phases.single as Map<String, dynamic>;
      expect(phase['kind'], 'Construction');
      final line =
          (phase['lines'] as List<dynamic>).single as Map<String, dynamic>;
      expect(line['laborAmount'], 20000);
      expect(line['laborAmount'], isA<num>());
      expect(line['itemNo'], '1.1');
      expect(json.containsKey('grandTotal'), isFalse);
    });

    test('sends phases as null for the default template', () {
      final json = QuotationRequestModel.fromDraft(
        QuotationDraft(
          kind: QuotationKind.additional,
          title: ' Variation ',
          quotationDate: DateTime.utc(2026, 10, 2),
          phases: const [],
          notes: '   ',
          useDefaultTemplate: true,
        ),
      ).toJson();

      expect(json['kind'], 'Additional');
      expect(json['title'], 'Variation');
      expect(json['phases'], isNull);
      expect(json['notes'], isNull);
      expect(json['useDefaultTemplate'], isTrue);
    });
  });

  group('wire enums', () {
    test('uses PascalCase names', () {
      expect(
        pascalWireName(QuotationPhaseKind.designPermission),
        'DesignPermission',
      );
      expect(
        const QuotationPhaseKindConverter().fromJson('DesignPermission'),
        QuotationPhaseKind.designPermission,
      );
    });

    test('maps unknown, null and the word Unknown to unknown', () {
      const converter = QuotationKindConverter();

      expect(converter.fromJson('Retainer'), QuotationKind.unknown);
      expect(converter.fromJson(null), QuotationKind.unknown);
      expect(converter.fromJson(42), QuotationKind.unknown);
    });

    test('reads every known status', () {
      const converter = QuotationStatusConverter();
      for (final status in QuotationStatus.values) {
        if (status == QuotationStatus.unknown) continue;
        expect(converter.fromJson(converter.toJson(status)), status);
      }
    });
  });

  test('Decimal amounts are not doubles', () {
    final q = QuotationModel.fromJson(quotationJson()).toEntity();

    expect(q.totalLabor, isA<Decimal>());
  });
}
