import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/config/app_config.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_attachment_upload.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export_request.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/plan_upload_dialog.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/file_fakes.dart';
import '../../fixtures/project_files_fixtures.dart';
import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';
import '../../helpers/projects_router.dart';

void main() {
  late MockProjectsRepository projects;
  late MockProjectWorkspaceRepository workspace;
  late MockProjectAccessRepository access;
  late MockProjectAttachmentsRepository attachments;
  late FakeFilePickerService picker;
  late FakeExternalLinkLauncher launcher;

  setUpAll(() {
    registerFallbackValue(DateTime.utc(2000));
    registerFallbackValue(sampleUpload());
    registerFallbackValue(sampleExportRequest());
  });

  setUp(() {
    projects = MockProjectsRepository();
    workspace = MockProjectWorkspaceRepository();
    access = MockProjectAccessRepository();
    attachments = MockProjectAttachmentsRepository();
    picker = FakeFilePickerService([
      UploadFile(
        fileName: 'ground.pdf',
        bytes: Uint8List.fromList([0x25, 0x50, 0x44, 0x46]),
        contentType: 'application/pdf',
      ),
    ]);
    launcher = FakeExternalLinkLauncher();
    when(
      () => projects.getProject(projectId),
    ).thenAnswer((_) async => Right<Failure, ProjectDetail>(sampleDetail()));
    when(() => attachments.listAttachments(projectId)).thenAnswer(
      (_) async => Right<Failure, List<ProjectAttachment>>([
        sampleAttachment(),
        sampleRelativeAttachment(),
      ]),
    );
    when(
      () => workspace.getLedger(
        projectId: projectId,
        from: any(named: 'from'),
        to: any(named: 'to'),
      ),
    ).thenAnswer((_) async => Right<Failure, ProjectLedger>(sampleLedger()));
    when(() => workspace.listQuotations(projectId)).thenAnswer(
      (_) async => Right<Failure, List<ProjectQuotation>>([sampleQuotation()]),
    );
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    required String tab,
    UserRole? role = UserRole.owner,
  }) => pumpProjectsRoutes(
    tester,
    location: '/projects/$projectId/workspace$tab',
    projects: projects,
    workspace: workspace,
    access: access,
    attachments: attachments,
    role: role,
    overrides: [
      filePickerServiceProvider.overrideWithValue(picker),
      externalLinkLauncherProvider.overrideWithValue(launcher),
      appConfigProvider.overrideWithValue(
        AppConfig.resolve(
          flavor: 'dev',
          apiBaseUrl: 'https://api.example.com/api/v1',
        ),
      ),
    ],
  );

  Finder inDialog(Finder finder) =>
      find.descendant(of: find.byType(Dialog), matching: finder);

  group('Plans & files', () {
    testWidgets('lists the files from GET attachments by category', (
      tester,
    ) async {
      await pump(tester, tab: '/plans');

      expect(find.text('Ground floor plan v2'), findsOneWidget);
      expect(find.text('3D view'), findsOneWidget);
      verify(() => attachments.listAttachments(projectId)).called(1);
      expect(tester.takeException(), isNull);
    });

    testWidgets('opens a file through its signed link made absolute', (
      tester,
    ) async {
      await pump(tester, tab: '/plans');

      await tester.tap(find.byTooltip('Open 3D view'));
      await tester.pumpAndSettle();

      expect(
        launcher.opened.single.toString(),
        'https://api.example.com/api/v1/files/file-2?token=abc',
      );
    });

    testWidgets('a viewer cannot open the upload form', (tester) async {
      await pump(tester, tab: '/plans', role: UserRole.viewer);

      await tester.tap(find.text('Add file'));
      await tester.pumpAndSettle();

      expect(find.text('Add plan files'), findsNothing);
    });

    testWidgets('uploads the chosen files under the chosen category', (
      tester,
    ) async {
      when(() => attachments.addAttachments(any())).thenAnswer(
        (_) async =>
            Right<Failure, List<ProjectAttachment>>([sampleAttachment()]),
      );
      await pump(tester, tab: '/plans', role: UserRole.siteSupervisor);

      await tester.tap(find.text('Add file'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Choose images or PDFs'));
      await tester.pumpAndSettle();
      expect(inDialog(find.text('ground.pdf')), findsOneWidget);
      await tester.tap(inDialog(find.text('Other project files')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ground floor plan').last);
      await tester.pumpAndSettle();
      await tester.tap(inDialog(find.text('Upload')));
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => attachments.addAttachments(captureAny()),
              ).captured.single
              as ProjectAttachmentUpload;
      expect(sent.projectId, projectId);
      expect(sent.type, ProjectAttachmentType.groundFloor);
      expect(sent.title, isNull);
      expect(sent.files.single.fileName, 'ground.pdf');
      expect(picker.requests.single.allowMultiple, isTrue);
      expect(find.text('Add plan files'), findsNothing);
      expect(find.text('1 file added.'), findsOneWidget);
    });

    testWidgets('asks for a file before uploading', (tester) async {
      await pump(tester, tab: '/plans');

      await tester.tap(find.text('Add file'));
      await tester.pumpAndSettle();
      await tester.tap(inDialog(find.text('Upload')));
      await tester.pumpAndSettle();

      expect(find.text('Choose at least one file.'), findsOneWidget);
      verifyNever(() => attachments.addAttachments(any()));
    });

    testWidgets('keeps the form and files when the upload fails', (
      tester,
    ) async {
      when(() => attachments.addAttachments(any())).thenAnswer(
        (_) async => const Left<Failure, List<ProjectAttachment>>(
          Failure.businessRule(
            message: "'ground.pdf' extension does not match the type.",
            code: 'FILE_UPLOAD_FAILED',
          ),
        ),
      );
      await pump(tester, tab: '/plans');

      await tester.tap(find.text('Add file'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Choose images or PDFs'));
      await tester.pumpAndSettle();
      await tester.tap(inDialog(find.text('Upload')));
      await tester.pumpAndSettle();

      expect(find.text('Add plan files'), findsOneWidget);
      expect(
        find.textContaining('extension does not match'),
        findsOneWidget,
      );
      expect(inDialog(find.text('ground.pdf')), findsOneWidget);
    });

    testWidgets('warns and drops the files when a timeout leaves the upload '
        'outcome unknown', (tester) async {
      when(() => attachments.addAttachments(any())).thenAnswer(
        (_) async => const Left<Failure, List<ProjectAttachment>>(
          Failure.network(
            message: 'send timeout',
            kind: NetworkErrorKind.timeout,
          ),
        ),
      );
      await pump(tester, tab: '/plans');
      clearInteractions(attachments);

      await tester.tap(find.text('Add file'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Choose images or PDFs'));
      await tester.pumpAndSettle();
      await tester.tap(inDialog(find.text('Upload')));
      await tester.pumpAndSettle();

      expect(find.text('Add plan files'), findsOneWidget);
      expect(
        find.text(PlanUploadDialog.outcomeUnknownMessage),
        findsOneWidget,
      );
      expect(inDialog(find.text('ground.pdf')), findsNothing);
      verify(() => attachments.listAttachments(projectId)).called(1);

      // A second press cannot resend the same files silently.
      await tester.tap(inDialog(find.text('Upload')));
      await tester.pumpAndSettle();

      expect(find.text('Choose at least one file.'), findsOneWidget);
      verify(() => attachments.addAttachments(any())).called(1);
    });
  });

  group('Ledger export', () {
    testWidgets('exports the range and opens the download on request', (
      tester,
    ) async {
      when(
        () => workspace.exportStatement(any()),
      ).thenAnswer((_) async => Right(sampleExport()));
      await pump(tester, tab: '/ledger?from=2026-10-01&to=2026-10-31');

      await tester.tap(find.text('Export'));
      await tester.pumpAndSettle();
      expect(find.textContaining('as set on the ledger'), findsOneWidget);
      await tester.tap(inDialog(find.text('Export')));
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => workspace.exportStatement(captureAny()),
              ).captured.single
              as ProjectStatementExportRequest;
      expect(sent.projectId, projectId);
      expect(sent.format, ProjectExportFormat.pdf);
      expect(sent.from, DateTime.utc(2026, 10));
      expect(sent.to, DateTime.utc(2026, 10, 31));
      expect(find.text('Statement ready'), findsOneWidget);
      expect(launcher.opened, isEmpty);

      await tester.tap(find.text('Download PDF'));
      await tester.pumpAndSettle();

      expect(
        launcher.opened.single.toString(),
        'https://api.example.com/api/v1/files/file-9?token=xyz',
      );
    });

    testWidgets('says the server default period when no dates are set', (
      tester,
    ) async {
      await pump(tester, tab: '/ledger');

      await tester.tap(find.text('Export'));
      await tester.pumpAndSettle();

      expect(find.textContaining('current month up to today'), findsOneWidget);
    });

    testWidgets('shows the server reason when the export failed', (
      tester,
    ) async {
      when(() => workspace.exportStatement(any())).thenAnswer(
        (_) async => Right(
          sampleExport(
            status: ProjectExportStatus.failed,
            downloadUrl: null,
            error: 'Renderer unavailable',
          ),
        ),
      );
      await pump(tester, tab: '/ledger');

      await tester.tap(find.text('Export'));
      await tester.pumpAndSettle();
      await tester.tap(inDialog(find.text('Export')));
      await tester.pumpAndSettle();

      expect(find.text('Export did not finish'), findsOneWidget);
      expect(find.text('Renderer unavailable'), findsOneWidget);
      expect(find.textContaining('Download'), findsNothing);
    });

    testWidgets('links to the project statement in Reports', (tester) async {
      final router = await pump(
        tester,
        tab: '/ledger?from=2026-10-01&to=2026-10-31',
      );

      await tester.tap(find.text('Statement in Reports'));
      await tester.pumpAndSettle();

      final location = Uri.parse(locationOf(router));
      expect(location.path, '/money/reports');
      expect(location.queryParameters['report'], 'projectStatement');
      expect(location.queryParameters['projectId'], projectId);
      expect(location.queryParameters['clientId'], clientId);
      expect(location.queryParameters['from'], '2026-10-01');
      expect(location.queryParameters['to'], '2026-10-31');
      final back = Uri.parse(location.queryParameters['returnTo']!);
      expect(back.path, '/projects/$projectId/workspace/ledger');
    });
  });

  testWidgets('the Quotations tab links to Quotations for this project', (
    tester,
  ) async {
    final router = await pump(tester, tab: '/quotations');

    await tester.tap(find.text('Open in Quotations'));
    await tester.pumpAndSettle();

    final location = Uri.parse(locationOf(router));
    expect(location.path, '/money/quotations');
    expect(location.queryParameters['projectId'], projectId);
    expect(location.queryParameters.containsKey('returnTo'), isTrue);
  });
}
