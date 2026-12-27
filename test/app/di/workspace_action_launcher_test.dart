import 'dart:async';
import 'dart:typed_data';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/di/workspace_action_launcher_impl.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/files/voice_speech_service.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_queries.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_mode.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_upload.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/voice_capture_input.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/materials_list_providers.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/presentation/pages/project_workspace_page.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/workspace_action_launcher.dart';
import 'package:mocktail/mocktail.dart';

import '../../features/materials/materials_mocks.dart';
import '../../features/projects/fixtures/projects_fixtures.dart';
import '../../features/projects/helpers/projects_mocks.dart';
import '../../helpers/file_fakes.dart';

void main() {
  late MockProjectsRepository projects;
  late MockProjectWorkspaceRepository workspace;
  late MockProjectAccessRepository access;

  setUpAll(() {
    registerFallbackValue(DateTime.utc(2000));
    registerFallbackValue(const CaptureUpload(files: []));
    registerFallbackValue(
      const VoiceCaptureInput(target: CaptureTarget.materialBill),
    );
    registerFallbackValue(CaptureTarget.materialBill);
    registerFallbackValue(
      CaptureDraft(
        vendorId: null,
        vendorName: null,
        projectId: null,
        billNumber: null,
        date: null,
        category: null,
        freight: Decimal.zero,
        loading: Decimal.zero,
        otherCharges: Decimal.zero,
        otherAdjustment: Decimal.zero,
        rounding: Decimal.zero,
        lines: const [],
        expenseKind: null,
        expenseName: null,
        amount: null,
        notes: null,
      ),
    );
  });

  setUp(() {
    projects = MockProjectsRepository();
    workspace = MockProjectWorkspaceRepository();
    access = MockProjectAccessRepository();
    when(
      () => projects.getProject(projectId),
    ).thenAnswer((_) async => Right<Failure, ProjectDetail>(sampleDetail()));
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
    when(
      () => workspace.listBills(
        projectId: projectId,
        page: any(named: 'page'),
      ),
    ).thenAnswer(
      (_) async => Right<Failure, Paged<ProjectBill>>(onePage([sampleBill()])),
    );
    when(() => workspace.listSettlements(projectId)).thenAnswer(
      (_) async =>
          Right<Failure, List<ProjectSettlement>>([sampleSettlement()]),
    );
    when(() => workspace.getSettlementPreview(projectId)).thenAnswer(
      (_) async =>
          Right<Failure, ProjectSettlement>(sampleSettlement(id: null)),
    );
    when(() => access.listAssignments(projectId)).thenAnswer(
      (_) async =>
          Right<Failure, List<ProjectAssignment>>([sampleAssignment()]),
    );
    when(access.listMembers).thenAnswer(
      (_) async => const Right<Failure, List<BusinessMember>>([sampleMember]),
    );
  });

  Future<GoRouter> pumpWorkspaceWithLauncher(
    WidgetTester tester, {
    required Future<List<CashAccountOption>> Function(Ref ref) loadAccounts,
    List<Override> extraOverrides = const [],
  }) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final router = GoRouter(
      initialLocation: AppRoutes.projects,
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (_, _, navigationShell) => Scaffold(body: navigationShell),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.projects,
                  builder: (_, _) =>
                      const Scaffold(body: Text('Projects List')),
                  routes: [
                    GoRoute(
                      path: AppRoutes.projectWorkspaceSegment,
                      name: AppRoutes.projectWorkspaceName,
                      builder: (_, state) => ProjectWorkspacePage(
                        projectId:
                            state.pathParameters[RouteParams.projectId] ?? '',
                        uri: state.uri,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: AppRoutes.advances,
          name: AppRoutes.advancesName,
          builder: (_, _) => const Scaffold(body: Text('Advances Route')),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          projectsRepositoryProvider.overrideWithValue(projects),
          projectWorkspaceRepositoryProvider.overrideWithValue(workspace),
          projectAccessRepositoryProvider.overrideWithValue(access),
          currentUserRoleProvider.overrideWithValue(UserRole.owner),
          workspaceActionLauncherProvider.overrideWithValue(
            const WorkspaceActionLauncherImpl(),
          ),
          cashAccountsProvider.overrideWith(loadAccounts),
          ...extraOverrides,
        ],
        child: MaterialApp.router(
          theme: AppTheme.light(),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    router.goNamed(
      AppRoutes.projectWorkspaceName,
      pathParameters: {RouteParams.projectId: projectId},
    );
    await tester.pumpAndSettle();
    return router;
  }

  testWidgets(
    'addCredit loads cash accounts in-place and never pops active project workspace',
    (tester) async {
      final completer = Completer<List<CashAccountOption>>();
      final router = await pumpWorkspaceWithLauncher(
        tester,
        loadAccounts: (_) => completer.future,
      );

      final addCreditButton = find.text('Add project credit').first;
      await tester.ensureVisible(addCreditButton);
      await tester.pumpAndSettle();
      await tester.tap(addCreditButton);
      await tester.pump();
      await tester.pump();

      expect(find.text('Loading cash accounts…'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(Dialog),
          matching: find.byType(BackButton),
        ),
        findsOneWidget,
      );
      expect(find.byTooltip('Close'), findsNothing);
      expect(find.widgetWithText(OutlinedButton, 'Close'), findsOneWidget);
      expect(
        router.routeInformationProvider.value.uri.path,
        '/projects/$projectId/workspace',
      );

      completer.complete(const [
        CashAccountOption(
          id: 'acct-1',
          name: 'Main Cash',
          type: CashAccountType.cash,
          isDefault: true,
          isActive: true,
        ),
      ]);
      await tester.pumpAndSettle();

      expect(find.text('Record client receipt'), findsOneWidget);
      expect(find.text('Advances Route'), findsNothing);
      expect(
        router.routeInformationProvider.value.uri.path,
        '/projects/$projectId/workspace',
      );

      await tester.tap(
        find.descendant(
          of: find.byType(Dialog),
          matching: find.byType(BackButton),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(Dialog), findsNothing);
      expect(
        router.routeInformationProvider.value.uri.path,
        '/projects/$projectId/workspace',
      );
      expect(find.byType(ProjectWorkspacePage), findsOneWidget);
      expect(find.text('Projects List'), findsNothing);
    },
  );

  testWidgets(
    'addCredit error dialog allows retry or close without leaving workspace',
    (tester) async {
      var shouldFail = true;
      final router = await pumpWorkspaceWithLauncher(
        tester,
        loadAccounts: (_) async {
          if (shouldFail) {
            Error.throwWithStackTrace(
              const Failure.network(),
              StackTrace.current,
            );
          }
          return const [
            CashAccountOption(
              id: 'acct-1',
              name: 'Main Cash',
              type: CashAccountType.cash,
              isDefault: true,
              isActive: true,
            ),
          ];
        },
      );

      final addCreditButton = find.text('Add project credit').first;
      await tester.ensureVisible(addCreditButton);
      await tester.pumpAndSettle();
      await tester.tap(addCreditButton);
      await tester.pumpAndSettle();

      expect(
        find.textContaining('Could not load cash accounts'),
        findsOneWidget,
      );
      expect(find.widgetWithText(OutlinedButton, 'Close'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);

      shouldFail = false;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(find.text('Record client receipt'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(
        router.routeInformationProvider.value.uri.path,
        '/projects/$projectId/workspace',
      );
      expect(find.byType(ProjectWorkspacePage), findsOneWidget);
      expect(find.text('Projects List'), findsNothing);
    },
  );

  testWidgets(
    'addBill opens CaptureModeDialog supporting camera photos and voice audio in-place',
    (tester) async {
      final captures = MockCaptureRepository();
      final camera = FakeCameraCaptureService(
        UploadFile(
          fileName: 'site-bill.jpg',
          bytes: Uint8List.fromList(const [1, 2, 3]),
          contentType: 'image/jpeg',
        ),
      );
      final picker = FakeFilePickerService();
      final recorder = FakeVoiceRecorderService(
        recordedAudio: UploadFile(
          fileName: 'voice-capture.wav',
          bytes: Uint8List.fromList(const [4, 5, 6]),
          contentType: 'audio/wav',
          fieldName: 'audio',
        ),
      );
      final speech = FakeVoiceSpeechService(
        '50 ചാക്ക് സിമന്റ് 498 രൂപ വീതം from Kaveri Hardware',
      );
      final photoCapture = Capture(
        id: 'cap-photo-1',
        mode: CaptureMode.image,
        target: CaptureTarget.materialBill,
        state: CaptureState.needsReview,
        projectId: projectId,
        vendorId: 'v-1',
        transcript: null,
        provider: 'vision',
        confidence: null,
        processingError: null,
        original: null,
        reviewed: null,
        reviewedNetAmount: null,
        attachments: const [],
        reviewedAtUtc: null,
        confirmedAtUtc: null,
        rejectedAtUtc: null,
        rejectReason: null,
        resultMaterialBillId: null,
        resultExpenseId: null,
        createdAtUtc: DateTime.utc(2026, 10, 15),
      );
      when(
        () => captures.uploadImages(any()),
      ).thenAnswer((_) async => Right(photoCapture));
      when(
        () => captures.getCapture(photoCapture.id),
      ).thenAnswer((_) async => Right(photoCapture));
      final voiceCapture = photoCapture.copyWith(
        id: 'cap-voice-1',
        mode: CaptureMode.voice,
      );
      when(
        () => captures.createVoice(any()),
      ).thenAnswer((_) async => Right(voiceCapture));
      when(
        () => captures.getCapture(voiceCapture.id),
      ).thenAnswer((_) async => Right(voiceCapture));
      when(
        () => captures.review(
          voiceCapture.id,
          any(),
          target: any(named: 'target'),
        ),
      ).thenAnswer((invocation) async {
        final fields = invocation.positionalArguments[1] as CaptureDraft;
        return Right(voiceCapture.copyWith(reviewed: fields));
      });

      final router = await pumpWorkspaceWithLauncher(
        tester,
        loadAccounts: (_) async => const [],
        extraOverrides: [
          captureRepositoryProvider.overrideWithValue(captures),
          cameraCaptureServiceProvider.overrideWithValue(camera),
          filePickerServiceProvider.overrideWithValue(picker),
          voiceRecorderServiceProvider.overrideWithValue(recorder),
          voiceSpeechServiceProvider.overrideWithValue(speech),
          materialProjectOptionsProvider.overrideWith(
            (_) async => const [
              ProjectOption(
                id: projectId,
                name: 'Greenfield Residence',
                clientName: 'Northstar Homes',
              ),
            ],
          ),
          materialVendorOptionsProvider.overrideWith(
            (_) async => const [
              VendorOption(
                id: 'v-1',
                name: 'Kaveri Hardware',
                isArchived: false,
              ),
            ],
          ),
        ],
      );

      final addBillButton = find.text('Add material bill').first;
      await tester.ensureVisible(addBillButton);
      await tester.pumpAndSettle();
      await tester.tap(addBillButton);
      await tester.pumpAndSettle();

      // Mode chooser inside Project Workspace lists all 4 modes.
      expect(find.text('Capture bill'), findsOneWidget);
      expect(find.text('Manual entry'), findsOneWidget);
      expect(find.text('Voice transcript'), findsOneWidget);
      expect(find.text('Photos'), findsOneWidget);
      expect(find.text('PDF'), findsOneWidget);

      // Photos mode offers both Take photo (camera) and Choose photos (storage),
      // pre-selects projectId, and opens Capture review in-place.
      await tester.tap(find.text('Photos'));
      await tester.pumpAndSettle();

      expect(find.text('Take photo'), findsOneWidget);
      expect(find.text('Choose photos'), findsOneWidget);
      expect(
        find.text('Greenfield Residence · Northstar Homes'),
        findsOneWidget,
      );

      await tester.tap(find.text('Take photo'));
      await tester.pumpAndSettle();
      expect(camera.calls, 1);
      expect(find.text('site-bill.jpg'), findsOneWidget);

      await tester.tap(find.text('Upload and read'));
      await tester.pumpAndSettle();

      final upload =
          verify(() => captures.uploadImages(captureAny())).captured.single
              as CaptureUpload;
      expect(upload.projectId, projectId);
      expect(find.text('Capture review · Photo'), findsOneWidget);
      expect(
        router.routeInformationProvider.value.uri.path,
        '/projects/$projectId/workspace',
      );

      await tester.tap(
        find.descendant(
          of: find.byType(Dialog),
          matching: find.byType(BackButton),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        router.routeInformationProvider.value.uri.path,
        '/projects/$projectId/workspace',
      );

      // Voice mode supports speech dictation (EN+ML), live bill preview,
      // mic recording, pre-selected project, and in-place review.
      await tester.ensureVisible(addBillButton);
      await tester.pumpAndSettle();
      await tester.tap(addBillButton);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Voice transcript'));
      await tester.pumpAndSettle();

      expect(find.text('Auto (EN + ML)'), findsOneWidget);
      expect(find.text('മലയാളം'), findsOneWidget);
      expect(find.text('Speak (EN / ML)'), findsOneWidget);
      expect(find.text('Record voice'), findsOneWidget);
      expect(find.text('Attach audio'), findsOneWidget);

      await tester.tap(find.text('മലയാളം'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Speak (EN / ML)'));
      await tester.pumpAndSettle();
      expect(speech.languages, [VoiceSpeechLanguage.malayalam]);
      expect(find.text('Stop dictation'), findsOneWidget);
      expect(find.text('Converted bill format'), findsOneWidget);
      expect(
        find.textContaining('Detected: Malayalam + English'),
        findsOneWidget,
      );
      expect(find.textContaining('Cement · 50 BAG'), findsOneWidget);

      await tester.tap(find.text('Stop dictation'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Record voice'));
      await tester.pumpAndSettle();
      expect(find.text('Stop recording'), findsOneWidget);

      await tester.tap(find.text('Stop recording'));
      await tester.pumpAndSettle();
      expect(find.text('voice-capture.wav'), findsOneWidget);

      await tester.tap(find.text('Create draft'));
      await tester.pumpAndSettle();

      final voiceInput =
          verify(() => captures.createVoice(captureAny())).captured.single
              as VoiceCaptureInput;
      expect(voiceInput.audio?.fileName, 'voice-capture.wav');
      expect(voiceInput.projectId, projectId);
      verify(
        () => captures.review(
          voiceCapture.id,
          any(),
          target: CaptureTarget.materialBill,
        ),
      ).called(1);
      expect(find.text('Capture review · Voice note'), findsOneWidget);
      expect(
        router.routeInformationProvider.value.uri.path,
        '/projects/$projectId/workspace',
      );
    },
  );
}
