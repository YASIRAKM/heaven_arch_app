import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/files/voice_speech_service.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/materials/domain/calculations/voice_bill_parser.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/features/materials/domain/entities/voice_capture_input.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/bill_form_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/capture_detail_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/materials_list_providers.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/materials_list_query_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/voice_capture_controller.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/file_fakes.dart';
import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockMaterialBillRepository bills;
  late MockCaptureRepository captures;
  late MockMaterialLookupRepository lookups;

  setUpAll(() {
    registerFallbackValue(const MaterialBillQuery());
    registerFallbackValue(const CaptureQuery());
    registerFallbackValue(billInput);
    registerFallbackValue(draft);
    registerFallbackValue(CaptureTarget.materialBill);
    registerFallbackValue(
      const VoiceCaptureInput(target: CaptureTarget.materialBill),
    );
  });

  setUp(() {
    bills = MockMaterialBillRepository();
    captures = MockCaptureRepository();
    lookups = MockMaterialLookupRepository();
  });

  ProviderContainer container({UserRole? role = UserRole.owner}) =>
      ProviderContainer.test(
        overrides: [
          materialBillRepositoryProvider.overrideWithValue(bills),
          captureRepositoryProvider.overrideWithValue(captures),
          materialLookupRepositoryProvider.overrideWithValue(lookups),
          currentUserRoleProvider.overrideWithValue(role),
          materialsClockProvider.overrideWithValue(
            () => DateTime(2026, 10, 15),
          ),
        ],
      );

  const failure = Failure.notFound(message: 'Missing');

  group('materialsBillsPage', () {
    test('goes from loading to the server page', () async {
      when(
        () => bills.getBills(any()),
      ).thenAnswer((_) async => Right(pageOf([bill])));
      final c = container();
      final sub = c.listen(materialsBillsPageProvider(null), (_, _) {});

      expect(sub.read().isLoading, isTrue);
      final page = await c.read(materialsBillsPageProvider(null).future);

      expect(page.items.single.id, billId);
    });

    test('goes from loading to the failure', () async {
      when(
        () => bills.getBills(any()),
      ).thenAnswer((_) async => const Left(failure));
      final c = container()
        ..listen(materialsBillsPageProvider(null), (_, _) {});

      await expectLater(
        c.read(materialsBillsPageProvider(null).future),
        throwsA(failure),
      );
    });

    test('sends the status from the URL and the page', () async {
      when(
        () => bills.getBills(any()),
      ).thenAnswer((_) async => Right(pageOf([bill])));
      final c = container()
        ..listen(
          materialsBillsPageProvider(MaterialBillStatus.draft),
          (_, _) {},
        );
      c
          .read(
            materialsListQueryControllerProvider(
              MaterialsScopes.bills(MaterialBillStatus.draft),
            ).notifier,
          )
          .setPage(3);

      await c.read(materialsBillsPageProvider(MaterialBillStatus.draft).future);

      final query =
          verify(() => bills.getBills(captureAny())).captured.last
              as MaterialBillQuery;
      expect(query.status, MaterialBillStatus.draft);
      expect(query.page, 3);
    });
  });

  group('materialsMetrics', () {
    test('counts this month, drafts and captures to review', () async {
      when(() => bills.getBills(any())).thenAnswer((invocation) async {
        final query =
            invocation.positionalArguments.single as MaterialBillQuery;
        return Right(
          pageOf(
            [bill],
            totalCount: query.status == MaterialBillStatus.draft ? 4 : 12,
          ),
        );
      });
      when(
        () => captures.getCaptures(any()),
      ).thenAnswer((_) async => Right(pageOf([capture], totalCount: 2)));
      final c = container()..listen(materialsMetricsProvider, (_, _) {});

      final metrics = await c.read(materialsMetricsProvider.future);

      expect(metrics.billsThisMonth, 12);
      expect(metrics.drafts, 4);
      expect(metrics.capturesToReview, 2);
      final monthQuery = verify(
        () => bills.getBills(captureAny()),
      ).captured.cast<MaterialBillQuery>().firstWhere((q) => q.from != null);
      expect(monthQuery.from, DateTime.utc(2026, 10));
      expect(monthQuery.to, DateTime.utc(2026, 10, 31));
    });

    test('a viewer gets no capture count and no capture request', () async {
      when(
        () => bills.getBills(any()),
      ).thenAnswer((_) async => Right(pageOf([bill])));
      final c = container(role: UserRole.viewer)
        ..listen(materialsMetricsProvider, (_, _) {});

      final metrics = await c.read(materialsMetricsProvider.future);

      expect(metrics.capturesToReview, isNull);
      verifyNever(() => captures.getCaptures(any()));
    });
  });

  test('materialVendorOptions leaves out archived vendors', () async {
    when(() => lookups.getVendors()).thenAnswer(
      (_) async => Right([
        ...vendors,
        vendors.first.copyWith(id: 'old', isArchived: true),
      ]),
    );
    final c = container()..listen(materialVendorOptionsProvider, (_, _) {});

    final options = await c.read(materialVendorOptionsProvider.future);

    expect(options.map((v) => v.id), [vendorId]);
  });

  group('BillFormController', () {
    test('creates a draft and bumps the revision', () async {
      when(
        () => bills.createBill(any()),
      ).thenAnswer((_) async => Right(bill));
      final c = container()..listen(billFormControllerProvider, (_, _) {});

      final pending = c
          .read(billFormControllerProvider.notifier)
          .submit(
            billInput,
          );
      expect(c.read(billFormControllerProvider).isRunning, isTrue);
      await pending;

      expect(c.read(billFormControllerProvider).result, bill);
      expect(c.read(dataRevisionProvider(DataTopic.materialBills)), 1);
    });

    test('edits through update when a bill id is given', () async {
      when(
        () => bills.updateBill(any(), any()),
      ).thenAnswer((_) async => Right(bill));
      final c = container()..listen(billFormControllerProvider, (_, _) {});

      await c
          .read(billFormControllerProvider.notifier)
          .submit(billInput, billId: billId);

      verify(() => bills.updateBill(billId, billInput)).called(1);
      verifyNever(() => bills.createBill(any()));
    });

    test('keeps the failure and does not bump the revision', () async {
      const validation = Failure.validation(message: 'Check the lines');
      when(
        () => bills.createBill(any()),
      ).thenAnswer((_) async => const Left(validation));
      final c = container()..listen(billFormControllerProvider, (_, _) {});

      await c.read(billFormControllerProvider.notifier).submit(billInput);

      expect(c.read(billFormControllerProvider).failure, validation);
      expect(c.read(dataRevisionProvider(DataTopic.materialBills)), 0);
    });
  });

  group('CaptureDetailController', () {
    test('saveReview reports success and the action', () async {
      when(
        () => captures.review(any(), any(), target: any(named: 'target')),
      ).thenAnswer((_) async => Right(capture));
      final c = container();
      final provider = captureDetailControllerProvider(captureId);
      c.listen(provider, (_, _) {});

      await c.read(provider.notifier).saveReview(draft);

      expect(c.read(provider).result, capture);
      expect(c.read(provider.notifier).action, CaptureAction.review);
      expect(c.read(dataRevisionProvider(DataTopic.materialBills)), 1);
    });

    test('reject keeps the server failure', () async {
      const invalid = Failure.invalidState(message: 'Already confirmed');
      when(
        () => captures.reject(any(), reason: any(named: 'reason')),
      ).thenAnswer((_) async => const Left(invalid));
      final c = container();
      final provider = captureDetailControllerProvider(captureId);
      c.listen(provider, (_, _) {});

      await c.read(provider.notifier).reject('Blurred photo');

      expect(c.read(provider).failure, invalid);
      expect(c.read(provider.notifier).action, CaptureAction.reject);
    });

    test('captureDetail loads the capture', () async {
      when(
        () => captures.getCapture(captureId),
      ).thenAnswer((_) async => Right(capture));
      final c = container()
        ..listen(captureDetailProvider(captureId), (_, _) {});

      final loaded = await c.read(captureDetailProvider(captureId).future);

      expect(loaded.id, captureId);
    });
  });

  group('VoiceCaptureController', () {
    test('creates a material bill capture from the transcript', () async {
      when(
        () => captures.createVoice(any()),
      ).thenAnswer((_) async => Right(capture));
      final c = container()..listen(voiceCaptureControllerProvider, (_, _) {});

      await c
          .read(voiceCaptureControllerProvider.notifier)
          .submit(transcript: '50 bags cement', projectId: projectId);

      final input =
          verify(() => captures.createVoice(captureAny())).captured.single
              as VoiceCaptureInput;
      expect(input.target, CaptureTarget.materialBill);
      expect(input.transcript, '50 bags cement');
      expect(c.read(voiceCaptureControllerProvider).result, capture);
    });

    test('records microphone audio and submits audio capture', () async {
      when(
        () => captures.createVoice(any()),
      ).thenAnswer((_) async => Right(capture));
      final recorder = FakeVoiceRecorderService(
        recordedAudio: UploadFile(
          fileName: 'voice-capture.wav',
          bytes: Uint8List.fromList(const [1, 2, 3, 4]),
          contentType: 'audio/wav',
          fieldName: 'audio',
        ),
      );
      final c = ProviderContainer.test(
        overrides: [
          captureRepositoryProvider.overrideWithValue(captures),
          voiceRecorderServiceProvider.overrideWithValue(recorder),
        ],
      )..listen(voiceCaptureControllerProvider, (_, _) {});

      await c.read(voiceCaptureControllerProvider.notifier).startRecording();
      expect(c.read(voiceCaptureControllerProvider).isRecording, isTrue);

      await c.read(voiceCaptureControllerProvider.notifier).stopRecording();
      expect(c.read(voiceCaptureControllerProvider).isRecording, isFalse);
      expect(
        c.read(voiceCaptureControllerProvider).audioFile?.fileName,
        'voice-capture.wav',
      );

      await c
          .read(voiceCaptureControllerProvider.notifier)
          .submit(projectId: projectId);

      final input =
          verify(() => captures.createVoice(captureAny())).captured.single
              as VoiceCaptureInput;
      expect(input.audio?.fileName, 'voice-capture.wav');
      expect(input.projectId, projectId);
      expect(c.read(voiceCaptureControllerProvider).result, capture);
    });

    test(
      'dictates Malayalam speech and saves converted bill draft via review',
      () async {
        final speech = FakeVoiceSpeechService('50 ചാക്ക് സിമന്റ് 498 രൂപ വീതം');
        when(
          () => captures.createVoice(any()),
        ).thenAnswer((_) async => Right(capture));
        when(
          () => captures.review(
            capture.id,
            any(),
            target: any(named: 'target'),
          ),
        ).thenAnswer((_) async => Right(capture));

        final c = ProviderContainer.test(
          overrides: [
            captureRepositoryProvider.overrideWithValue(captures),
            voiceSpeechServiceProvider.overrideWithValue(speech),
          ],
        )..listen(voiceCaptureControllerProvider, (_, _) {});

        var transcript = '';
        c
            .read(voiceCaptureControllerProvider.notifier)
            .setSpeechLanguage(VoiceSpeechLanguage.malayalam);
        await c
            .read(voiceCaptureControllerProvider.notifier)
            .startDictation(
              baseTranscript: transcript,
              onTranscriptUpdated: (v) => transcript = v,
            );
        expect(speech.languages, [VoiceSpeechLanguage.malayalam]);
        expect(transcript, '50 ചാക്ക് സിമന്റ് 498 രൂപ വീതം');

        await c.read(voiceCaptureControllerProvider.notifier).stopDictation();
        expect(c.read(voiceCaptureControllerProvider).isListening, isFalse);

        final parsed = VoiceBillParser.parse(transcript);
        await c
            .read(voiceCaptureControllerProvider.notifier)
            .submit(
              transcript: transcript,
              projectId: projectId,
              convertedDraft: parsed.toCaptureDraft(projectId: projectId),
            );

        verify(
          () => captures.review(
            capture.id,
            any(),
            target: CaptureTarget.materialBill,
          ),
        ).called(1);
      },
    );
  });

  // testWidgets runs in a fake-time zone, so the debounce timer is driven by
  // `tester.pump` instead of real time.
  testWidgets('MaterialsListQueryController debounces search', (tester) async {
    final c = container();
    final provider = materialsListQueryControllerProvider('bills:all');
    c.listen(provider, (_, _) {});

    c.read(provider.notifier)
      ..setPage(2)
      ..setSearch(' cem')
      ..setSearch(' cement ');
    expect(c.read(provider).search, '');

    await tester.pump(MaterialsListQueryController.debounce);

    expect(c.read(provider).search, 'cement');
    expect(c.read(provider).page, 1);
  });
}
