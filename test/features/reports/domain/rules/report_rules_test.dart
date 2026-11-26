import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/domain/rules/report_rules.dart';

void main() {
  group('period', () {
    test('accepts missing dates, so the server applies its defaults', () {
      expect(ReportRules.period(null, DateTime.utc(2026)), isNull);
      expect(ReportRules.period(DateTime.utc(2026), null), isNull);
    });

    test('accepts the same day', () {
      final day = DateTime.utc(2026, 10, 5);
      expect(ReportRules.period(day, day), isNull);
    });

    test('rejects from after to on the from field', () {
      final failure = ReportRules.period(
        DateTime.utc(2026, 10, 6),
        DateTime.utc(2026, 10, 5),
      );
      expect(failure?.fields['from'], ["'from' must be on or before 'to'."]);
    });

    test('accepts exactly 366 × 3 days', () {
      final from = DateTime.utc(2020);
      final to = from.add(const Duration(days: ReportRules.maxRangeDays));
      expect(ReportRules.period(from, to), isNull);
    });

    test('rejects a longer range on the to field', () {
      final from = DateTime.utc(2020);
      final to = from.add(const Duration(days: ReportRules.maxRangeDays + 1));
      expect(ReportRules.period(from, to)?.fields['to'], [
        'Date range cannot exceed three years.',
      ]);
    });
  });

  group('exportRequest', () {
    ExportRequest request(
      ExportReportType type, {
      String? projectId,
      String? vendorId,
      ExportFormat format = ExportFormat.pdf,
    }) => ExportRequest(
      reportType: type,
      format: format,
      projectId: projectId,
      vendorId: vendorId,
    );

    test('requires projectId for a project statement', () {
      final failure = ReportRules.exportRequest(
        request(ExportReportType.projectStatement),
      );
      expect(failure?.fields.keys, ['projectId']);
    });

    test('requires vendorId for a vendor statement', () {
      final failure = ReportRules.exportRequest(
        request(ExportReportType.vendorStatement),
      );
      expect(failure?.fields.keys, ['vendorId']);
    });

    test('requires the document id for quotation, settlement, payroll run', () {
      expect(
        ReportRules.exportRequest(
          request(ExportReportType.quotation),
        )?.fields.keys,
        ['quotationId'],
      );
      expect(
        ReportRules.exportRequest(
          request(ExportReportType.settlement),
        )?.fields.keys,
        ['settlementId'],
      );
      expect(
        ReportRules.exportRequest(
          request(ExportReportType.payrollRun),
        )?.fields.keys,
        ['payrollRunId'],
      );
    });

    test('rejects an unknown format', () {
      final failure = ReportRules.exportRequest(
        request(ExportReportType.dashboard, format: ExportFormat.unknown),
      );
      expect(failure?.fields.keys, ['format']);
    });

    test('accepts a complete request', () {
      expect(
        ReportRules.exportRequest(
          request(ExportReportType.projectStatement, projectId: 'p1'),
        ),
        isNull,
      );
    });
  });

  group('shareRequest', () {
    test('requires exactly one of exportId and attachmentId', () {
      expect(
        ReportRules.shareRequest(const ShareRequest())?.fields.keys,
        ['exportId'],
      );
      expect(
        ReportRules.shareRequest(
          const ShareRequest(exportId: 'e', attachmentId: 'a'),
        )?.fields.keys,
        ['exportId'],
      );
    });

    test('accepts 1 and 168 hours and rejects 0 and 169', () {
      ShareRequest withHours(int h) =>
          ShareRequest(exportId: 'e', expiresInHours: h);
      expect(ReportRules.shareRequest(withHours(1)), isNull);
      expect(ReportRules.shareRequest(withHours(168)), isNull);
      expect(
        ReportRules.shareRequest(withHours(0))?.fields.keys,
        ['expiresInHours'],
      );
      expect(
        ReportRules.shareRequest(withHours(169))?.fields.keys,
        ['expiresInHours'],
      );
    });

    test('rejects a label over 200 characters', () {
      final failure = ReportRules.shareRequest(
        ShareRequest(exportId: 'e', label: 'x' * 201),
      );
      expect(failure?.fields.keys, ['label']);
    });
  });
}
