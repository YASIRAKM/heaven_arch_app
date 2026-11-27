import 'dart:typed_data';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_upload.dart';
import 'package:heavens_architecture/features/materials/domain/entities/confirm_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_routes.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/file_fakes.dart';
import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

const _compact = Size(400, 900);
const _expanded = Size(1280, 900);

void main() {
  late MockMaterialBillRepository bills;
  late MockCaptureRepository captures;
  late MockMaterialLookupRepository lookups;
  late FakeFilePickerService picker;

  setUpAll(() {
    registerFallbackValue(const MaterialBillQuery());
    registerFallbackValue(const CaptureQuery());
    registerFallbackValue(const CaptureUpload(files: []));
    registerFallbackValue(const ConfirmCaptureInput(confirmedNetAmount: null));
  });

  setUp(() {
    bills = MockMaterialBillRepository();
    captures = MockCaptureRepository();
    lookups = MockMaterialLookupRepository();
    picker = FakeFilePickerService([
      UploadFile(
        fileName: 'bill.jpg',
        bytes: Uint8List.fromList(const [0xFF, 0xD8, 0xFF]),
        contentType: 'image/jpeg',
      ),
    ]);
    when(
      () => bills.getBills(any()),
    ).thenAnswer((_) async => Right(pageOf([bill])));
    when(
      () => captures.getCaptures(any()),
    ).thenAnswer((_) async => Right(pageOf([capture])));
    when(
      () => captures.getCapture(any()),
    ).thenAnswer((_) async => Right(capture));
    when(
      () => lookups.getVendors(),
    ).thenAnswer((_) async => const Right(vendors));
    when(
      () => lookups.getProjects(),
    ).thenAnswer((_) async => const Right(projects));
  });

  Future<GoRouter> pumpAt(
    WidgetTester tester,
    String location, {
    UserRole? role = UserRole.owner,
    Size size = _expanded,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        ShellRoute(
          builder: (context, state, child) => Scaffold(body: child),
          routes: materialsRoutes(),
        ),
        GoRoute(
          path: AppRoutes.fileViewer,
          name: AppRoutes.fileViewerName,
          builder: (context, state) => Text('File ${state.uri}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          materialBillRepositoryProvider.overrideWithValue(bills),
          captureRepositoryProvider.overrideWithValue(captures),
          materialLookupRepositoryProvider.overrideWithValue(lookups),
          currentUserRoleProvider.overrideWithValue(role),
          filePickerServiceProvider.overrideWithValue(picker),
        ],
        child: MaterialApp.router(
          theme: AppTheme.light(),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  group('MaterialsPage', () {
    for (final (name, size) in [
      ('compact', _compact),
      ('expanded', _expanded),
    ]) {
      testWidgets('shows the bills from the server at $name width', (
        tester,
      ) async {
        await pumpAt(tester, AppRoutes.materials, size: size);

        expect(find.text('Materials & bills'), findsWidgets);
        expect(find.text('Capture bill'), findsWidgets);
        // Compact widths build the rows lazily below the metrics and notes.
        await tester.scrollUntilVisible(
          find.text('W-1793039272'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('W-1793039272'), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('owner sees the bills and captures views', (tester) async {
      await pumpAt(tester, AppRoutes.materials);

      expect(find.text('Captures'), findsWidgets);
    });

    testWidgets('a viewer gets no captures view and no capture request', (
      tester,
    ) async {
      await pumpAt(
        tester,
        '${AppRoutes.materials}?view=captures',
        role: UserRole.viewer,
      );

      expect(find.text('Recent bills'), findsOneWidget);
      verifyNever(() => captures.getCaptures(any()));
    });

    testWidgets('the captures view lists captures', (tester) async {
      await pumpAt(tester, '${AppRoutes.materials}?view=captures');

      expect(find.text('Needs review'), findsWidgets);
    });

    testWidgets('photo capture uploads the chosen files and opens the draft', (
      tester,
    ) async {
      when(
        () => captures.uploadImages(any()),
      ).thenAnswer((_) async => Right(capture));
      await pumpAt(tester, AppRoutes.materials);

      await tester.tap(find.text('Capture bill').first);
      await tester.pumpAndSettle();
      expect(find.textContaining('not available'), findsNothing);
      await tester.tap(find.text('Photos').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Choose photos'));
      await tester.pumpAndSettle();
      expect(find.text('bill.jpg'), findsOneWidget);
      await tester.tap(find.text('Upload and read'));
      await tester.pumpAndSettle();

      final upload =
          verify(() => captures.uploadImages(captureAny())).captured.single
              as CaptureUpload;
      expect(upload.files.single.fileName, 'bill.jpg');
      expect(find.text('Photo capture'), findsWidgets);
    });

    testWidgets('file capture refuses to upload with no file', (
      tester,
    ) async {
      await pumpAt(tester, AppRoutes.materials);

      await tester.tap(find.text('Capture bill').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('PDF').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Upload and read'));
      await tester.pumpAndSettle();

      expect(find.text('Choose at least one file.'), findsOneWidget);
      verifyNever(() => captures.uploadPdfs(any()));
    });

    testWidgets('a supervisor must link a photo capture to a project', (
      tester,
    ) async {
      await pumpAt(tester, AppRoutes.materials, role: UserRole.siteSupervisor);

      await tester.tap(find.text('Capture bill').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Photos').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Choose photos'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Upload and read'));
      await tester.pumpAndSettle();

      expect(find.text('Project *'), findsOneWidget);
      verifyNever(() => captures.uploadImages(any()));
    });

    testWidgets('a failed load offers a retry', (tester) async {
      when(() => bills.getBills(any())).thenAnswer(
        (_) async => const Left(Failure.network()),
      );

      await pumpAt(tester, AppRoutes.materials);

      expect(find.text('Try again'), findsWidgets);
    });
  });

  group('CaptureDetailPage', () {
    String detail() => '${AppRoutes.materials}/$captureId';

    for (final (name, size) in [
      ('compact', _compact),
      ('expanded', _expanded),
    ]) {
      testWidgets('owner can review, reprocess and reject at $name width', (
        tester,
      ) async {
        await pumpAt(tester, detail(), size: size);

        expect(find.text('Photo capture'), findsWidgets);
        expect(find.text('Review draft'), findsWidgets);
        expect(find.text('Reprocess'), findsWidgets);
        expect(find.text('Reject'), findsWidgets);
      });
    }

    testWidgets('confirm waits for a saved review', (tester) async {
      await pumpAt(tester, detail());

      expect(find.text('Confirm & post bill'), findsWidgets);
      expect(find.textContaining('not available'), findsNothing);
      await tester.tap(find.text('Confirm & post bill').first);
      await tester.pumpAndSettle();

      verifyNever(() => captures.confirm(any(), any()));
    });

    testWidgets('confirm names the net and sends exactly it', (tester) async {
      when(() => captures.getCapture(any())).thenAnswer(
        (_) async => Right(
          captureWith(
            reviewedAtUtc: '2026-10-26T18:30:00Z',
            reviewedNetAmount: 118,
          ),
        ),
      );
      when(() => captures.confirm(any(), any())).thenAnswer(
        (_) async => Right(
          captureWith(state: 'Confirmed', resultMaterialBillId: billId),
        ),
      );
      await pumpAt(tester, detail());

      await tester.tap(find.text('Confirm & post bill').first);
      await tester.pumpAndSettle();
      expect(find.textContaining('118.00'), findsWidgets);
      expect(find.textContaining('Bright Electricals'), findsWidgets);
      await tester.tap(find.text('Confirm & post'));
      await tester.pumpAndSettle();

      final input =
          verify(
                () => captures.confirm(captureId, captureAny()),
              ).captured.single
              as ConfirmCaptureInput;
      expect(input.confirmedNetAmount, Decimal.fromInt(118));
      expect(find.textContaining('Bill created and posted'), findsOneWidget);
    });

    testWidgets('a net mismatch shows the server field reason and reloads '
        'the capture', (tester) async {
      when(() => captures.getCapture(any())).thenAnswer(
        (_) async => Right(
          captureWith(
            reviewedAtUtc: '2026-10-26T18:30:00Z',
            reviewedNetAmount: 118,
          ),
        ),
      );
      // `ValidationException("confirmedNetAmount", ...)` keeps the generic
      // message and puts the reason in `fields`.
      when(() => captures.confirm(any(), any())).thenAnswer(
        (_) async => const Left(
          Failure.validation(
            message: 'One or more fields are invalid.',
            fields: {
              'confirmedNetAmount': [
                _mismatchReason,
              ],
            },
          ),
        ),
      );
      await pumpAt(tester, detail());
      await tester.tap(find.text('Confirm & post bill').first);
      await tester.pumpAndSettle();
      clearInteractions(captures);

      await tester.tap(find.text('Confirm & post'));
      await tester.pumpAndSettle();

      expect(find.textContaining('does not match'), findsOneWidget);
      expect(find.textContaining('has been reloaded'), findsOneWidget);
      expect(find.text('Confirm & post'), findsOneWidget);
      verify(() => captures.getCapture(any())).called(1);
    });

    testWidgets('a missing draft field is shown without reloading', (
      tester,
    ) async {
      when(() => captures.getCapture(any())).thenAnswer(
        (_) async => Right(
          captureWith(
            reviewedAtUtc: '2026-10-26T18:30:00Z',
            reviewedNetAmount: 118,
          ),
        ),
      );
      when(() => captures.confirm(any(), any())).thenAnswer(
        (_) async => const Left(
          Failure.validation(
            message: 'One or more fields are invalid.',
            fields: {
              'vendorId': ['Choose the vendor.'],
            },
          ),
        ),
      );
      await pumpAt(tester, detail());
      await tester.tap(find.text('Confirm & post bill').first);
      await tester.pumpAndSettle();
      clearInteractions(captures);

      await tester.tap(find.text('Confirm & post'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Choose the vendor.'), findsOneWidget);
      expect(find.textContaining('has been reloaded'), findsNothing);
      verifyNever(() => captures.getCapture(any()));
    });

    testWidgets('a site supervisor is not offered confirm', (tester) async {
      await pumpAt(tester, detail(), role: UserRole.siteSupervisor);

      expect(find.text('Review draft'), findsWidgets);
      expect(find.text('Confirm & post bill'), findsNothing);
    });

    testWidgets('a rejected capture offers no actions', (tester) async {
      when(
        () => captures.getCapture(any()),
      ).thenAnswer((_) async => Right(captureWith(state: 'Rejected')));

      await pumpAt(tester, detail());

      expect(find.text('Review draft'), findsNothing);
      expect(find.text('Reject'), findsNothing);
    });

    testWidgets('a missing capture offers the way back', (tester) async {
      when(() => captures.getCapture(any())).thenAnswer(
        (_) async => const Left(Failure.notFound(message: 'Capture not found')),
      );

      await pumpAt(tester, detail());

      expect(find.text('Back to materials'), findsOneWidget);
    });

    testWidgets('reject sends the reason and closes on success', (
      tester,
    ) async {
      when(
        () => captures.reject(any(), reason: any(named: 'reason')),
      ).thenAnswer((_) async => Right(captureWith(state: 'Rejected')));
      await pumpAt(tester, detail());

      await tester.tap(find.text('Reject').first);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).last, ' Blurred ');
      await tester.tap(find.text('Reject capture').last);
      await tester.pumpAndSettle();

      verify(() => captures.reject(captureId, reason: 'Blurred')).called(1);
      expect(find.text('Capture rejected.'), findsOneWidget);
    });

    testWidgets(
      'tapping a source attachment opens the file viewer with returnTo',
      (
        tester,
      ) async {
        final router = await pumpAt(tester, detail());

        await tester.scrollUntilVisible(
          find.text('receipt.png'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.ensureVisible(find.text('receipt.png'));
        await tester.tap(find.text('receipt.png'));
        await tester.pumpAndSettle();

        final uri = router.routeInformationProvider.value.uri;
        expect(uri.path, '/files/2c4beaba-2ea8-423f-92cb-fc266378de84');
        expect(uri.queryParameters['returnTo'], detail());
      },
    );
  });
}

const _mismatchReason =
    'Confirmed total 118.00 does not match the calculated '
    'net 120.00. Review the bill and confirm again.';
