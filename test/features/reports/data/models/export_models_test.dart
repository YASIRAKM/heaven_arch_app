import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/reports/data/models/export_job_model.dart';
import 'package:heavens_architecture/features/reports/data/models/export_request_model.dart';
import 'package:heavens_architecture/features/reports/data/models/share_link_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';

import '../../fixtures/reports_fixtures.dart';

Map<String, dynamic> _wire(Map<String, dynamic> json) =>
    jsonDecode(jsonEncode(json)) as Map<String, dynamic>;

void main() {
  group('ExportJobModel', () {
    test('maps the example job', () {
      final job = ExportJobModel.fromJson(exportJobJson()).toEntity();

      expect(job.reportType, ExportReportType.projectStatement);
      expect(job.format, ExportFormat.xlsx);
      expect(job.status, ExportStatus.completed);
      expect(job.sizeBytes, 10699);
      expect(job.expiresAtUtc.isUtc, isTrue);
      expect(job.downloadUrl, startsWith('/api/v1/files/'));
    });

    test('keeps the error of a failed job', () {
      final job = ExportJobModel.fromJson(
        exportJobJson(status: 'Failed', error: 'Boom', downloadUrl: null),
      ).toEntity();

      expect(job.status, ExportStatus.failed);
      expect(job.error, 'Boom');
      expect(job.downloadUrl, isNull);
    });

    test('maps an unknown status to unknown', () {
      final job = ExportJobModel.fromJson(
        exportJobJson(status: 'Archived'),
      ).toEntity();
      expect(job.status, ExportStatus.unknown);
    });

    test('round-trips through toJson', () {
      final model = ExportJobModel.fromJson(exportJobJson());
      expect(ExportJobModel.fromJson(_wire(model.toJson())), model);
    });
  });

  group('ExportRequestModel', () {
    test('serializes to the exact example request', () {
      final model = ExportRequestModel.fromEntity(
        ExportRequest(
          reportType: ExportReportType.projectStatement,
          format: ExportFormat.xlsx,
          from: DateTime.utc(2026, 10),
          to: DateTime.utc(2026, 12, 31),
          projectId: projectId,
          includeAttachments: true,
        ),
      );

      expect(_wire(model.toJson()), exportRequestJson());
    });
  });

  group('ShareLinkModel', () {
    test('maps an active and a revoked link', () {
      final active = ShareLinkModel.fromJson(shareJson()).toEntity();
      final revoked = ShareLinkModel.fromJson(
        shareJson(revokedAtUtc: '2026-10-26T18:15:27.911589Z'),
      ).toEntity();

      expect(active.revokedAtUtc, isNull);
      expect(active.label, 'Quotation for client');
      expect(revoked.revokedAtUtc, isNotNull);
    });

    test('round-trips through toJson', () {
      final model = ShareLinkModel.fromJson(shareJson());
      expect(ShareLinkModel.fromJson(_wire(model.toJson())), model);
    });

    test('ShareRequestModel sends every key', () {
      final json = ShareRequestModel.fromEntity(
        const ShareRequest(
          exportId: 'e1',
          expiresInHours: 24,
          label: 'Quotation for client',
        ),
      ).toJson();

      expect(json, {
        'exportId': 'e1',
        'attachmentId': null,
        'expiresInHours': 24,
        'label': 'Quotation for client',
      });
    });
  });
}
