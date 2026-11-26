import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_export_request.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_labels.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_links.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

import '../../fixtures/reports_fixtures.dart';

void main() {
  group('ReportFamily', () {
    test('Owner and Administrator see all seven families', () {
      expect(ReportFamily.visible(role: UserRole.owner), hasLength(7));
      expect(ReportFamily.visible(role: UserRole.administrator), hasLength(7));
    });

    test('Supervisor, Viewer and no session see only any-member reports', () {
      for (final role in [UserRole.siteSupervisor, UserRole.viewer, null]) {
        expect(ReportFamily.visible(role: role), [
          ReportFamily.projectStatement,
          ReportFamily.profitLoss,
        ]);
      }
    });

    test('groups follow the prototype catalogue', () {
      expect(
        ReportFamily.visible(
          role: UserRole.owner,
          group: ReportGroup.operations,
        ),
        [ReportFamily.payroll, ReportFamily.vehicles],
      );
    });

    test('search matches name, scope and filters text', () {
      expect(
        ReportFamily.visible(role: UserRole.owner, search: 'VENDOR'),
        [ReportFamily.vendorStatement],
      );
      expect(
        ReportFamily.visible(role: UserRole.owner, search: 'employee'),
        [ReportFamily.payroll],
      );
    });

    test('profit and loss needs a project only for limited roles', () {
      expect(ReportFamily.profitLoss.requiredSubject(UserRole.owner), isNull);
      expect(
        ReportFamily.profitLoss.requiredSubject(UserRole.viewer),
        ReportLookupKind.project,
      );
      expect(
        ReportFamily.vendorStatement.requiredSubject(UserRole.owner),
        ReportLookupKind.vendor,
      );
    });

    test('query values round-trip', () {
      for (final family in ReportFamily.values) {
        expect(ReportFamily.fromQueryValue(family.queryValue), family);
      }
      expect(ReportFamily.fromQueryValue('bogus'), isNull);
    });
  });

  group('ReportsRouteState', () {
    test('round-trips a preview through its location', () {
      final state = ReportsRouteState(
        family: ReportFamily.projectStatement,
        from: DateTime.utc(2026, 10),
        to: DateTime.utc(2026, 10, 31),
        clientId: 'c1',
        projectId: 'p1',
        returnContext: const ReturnContext(
          path: '/clients/c1',
          label: 'Client',
        ),
      );

      final restored = ReportsRouteState.fromUri(Uri.parse(state.location));

      expect(restored, state);
    });

    test('omits defaults from the catalogue location', () {
      expect(const ReportsRouteState().location, '/money/reports');
      expect(
        const ReportsRouteState(view: ReportsView.exports, page: 2).location,
        '/money/reports?view=exports&page=2',
      );
    });

    test('ignores malformed values', () {
      final state = ReportsRouteState.fromUri(
        Uri.parse('/money/reports?view=x&report=y&from=2026-02-30&page=-3'),
      );

      expect(state, const ReportsRouteState());
    });

    test('query keeps only the filters the family uses', () {
      const state = ReportsRouteState(
        family: ReportFamily.payroll,
        projectId: 'p1',
        employeeId: 'e1',
      );

      expect(state.query, const ReportQuery(employeeId: 'e1'));
    });

    test('changing the client clears the project', () {
      const state = ReportsRouteState(clientId: 'c1', projectId: 'p1');

      final next = state.withSelection(ReportLookupKind.client, 'c2');

      expect(next.clientId, 'c2');
      expect(next.projectId, isNull);
    });
  });

  group('labels', () {
    test('export status tones carry text', () {
      expect(ExportStatus.completed.label, 'Ready');
      expect(ExportStatus.completed.tone, StatusTone.success);
      expect(ExportStatus.failed.tone, StatusTone.danger);
    });

    test('share link state follows revoke and expiry', () {
      final now = DateTime.utc(2026, 10, 26, 12);
      expect(
        ShareLinkState.of(
          shareLink(expiresAtUtc: DateTime.utc(2026, 10, 27)),
          now,
        ),
        ShareLinkState.active,
      );
      expect(
        ShareLinkState.of(
          shareLink(expiresAtUtc: DateTime.utc(2026, 10, 26)),
          now,
        ),
        ShareLinkState.expired,
      );
      expect(
        ShareLinkState.of(
          shareLink(revokedAtUtc: DateTime.utc(2026, 10, 25)),
          now,
        ),
        ShareLinkState.revoked,
      );
    });

    test('file sizes read naturally', () {
      expect(formatFileSize(null), 'Not available');
      expect(formatFileSize(512), '512 B');
      expect(formatFileSize(10699), '10.4 KB');
      expect(formatFileSize(5 * 1024 * 1024), '5.0 MB');
    });
  });

  group('resolveApiLink', () {
    test('resolves a server-relative link against the API host', () {
      expect(
        resolveApiLink(
          'https://api.example.com/api/v1/',
          '/api/v1/files/1?t=x',
        ),
        'https://api.example.com/api/v1/files/1?t=x',
      );
    });

    test('keeps an absolute link and a link with no usable base', () {
      expect(
        resolveApiLink('https://a.com', 'https://b.com/x'),
        'https://b.com/x',
      );
      expect(resolveApiLink('', '/api/v1/x'), '/api/v1/x');
    });
  });

  group('reportExportRequest', () {
    test('carries the preview period and filters', () {
      final request = reportExportRequest(
        family: ReportFamily.projectStatement,
        query: ReportQuery(from: DateTime.utc(2026, 10), projectId: 'p1'),
        format: ExportFormat.xlsx,
        includeAttachments: true,
      );

      expect(request.reportType, ExportReportType.projectStatement);
      expect(request.from, DateTime.utc(2026, 10));
      expect(request.projectId, 'p1');
      expect(request.includeAttachments, isTrue);
    });

    test('drops the attachment list for other families', () {
      final request = reportExportRequest(
        family: ReportFamily.profitLoss,
        query: const ReportQuery(),
        format: ExportFormat.pdf,
        includeAttachments: true,
      );

      expect(request.includeAttachments, isFalse);
    });
  });

  group('client scope', () {
    test('profit and loss with a client and no project warns', () {
      const state = ReportsRouteState(
        family: ReportFamily.profitLoss,
        clientId: 'c1',
      );

      expect(state.query.projectId, isNull);
      expect(
        state.clientScopeNotice,
        'These figures are business-wide until you choose a project. '
        'The client only narrows the project list.',
      );
    });

    test('vehicles with a client and no project warns', () {
      const state = ReportsRouteState(
        family: ReportFamily.vehicles,
        clientId: 'c1',
      );

      expect(state.clientScopeNotice, startsWith('These figures cover every'));
    });

    test('no warning with a project, without a client, or on a statement', () {
      const withProject = ReportsRouteState(
        family: ReportFamily.profitLoss,
        clientId: 'c1',
        projectId: 'p1',
      );
      const noClient = ReportsRouteState(family: ReportFamily.profitLoss);
      const statement = ReportsRouteState(
        family: ReportFamily.projectStatement,
        clientId: 'c1',
      );

      expect(withProject.clientScopeNotice, isNull);
      expect(noClient.clientScopeNotice, isNull);
      expect(statement.clientScopeNotice, isNull);
    });

    test('the client picker says it only narrows projects', () {
      expect(
        ReportLookupKind.client.pickerLabel,
        'Client (narrows the project list)',
      );
      expect(ReportLookupKind.project.pickerLabel, 'Project');
    });
  });

  group('ReportLookupResult', () {
    test('is partial when the server has more matches', () {
      const partial = ReportLookupResult(
        options: projectOptions,
        totalCount: 340,
      );

      expect(partial.isPartial, isTrue);
      expect(projectLookup.isPartial, isFalse);
    });
  });
}
