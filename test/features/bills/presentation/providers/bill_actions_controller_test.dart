import 'dart:typed_data';

import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/file_picker_service.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bill_actions_controller.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_file.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/file_fakes.dart';
import '../../../materials/fixtures/materials_fixtures.dart';
import '../../../materials/materials_mocks.dart';

void main() {
  late MockMaterialBillRepository bills;
  late FakeFilePickerService picker;
  final key = IdempotencyKey('post-key-1');
  final posted = billWith(status: MaterialBillStatus.posted);

  setUpAll(() {
    registerFallbackValue(Decimal.zero);
    registerFallbackValue(returnInput);
    registerFallbackValue(IdempotencyKey('fallback'));
    registerFallbackValue(<CaptureFile>[]);
  });

  setUp(() {
    bills = MockMaterialBillRepository();
    picker = FakeFilePickerService([
      UploadFile(
        fileName: 'bill.pdf',
        bytes: Uint8List.fromList(const [0x25, 0x50, 0x44, 0x46]),
        contentType: 'application/pdf',
      ),
      UploadFile(
        fileName: 'page.jpg',
        bytes: Uint8List.fromList(const [0xFF, 0xD8, 0xFF]),
        contentType: 'image/jpeg',
      ),
    ]);
  });

  ProviderContainer container() => ProviderContainer.test(
    overrides: [
      billsMaterialBillRepositoryProvider.overrideWithValue(bills),
      filePickerServiceProvider.overrideWithValue(picker),
    ],
  );

  ProviderContainer listening() {
    final c = container()
      ..listen(billActionsControllerProvider(billId), (_, _) {});
    return c;
  }

  BillActionsController notifier(ProviderContainer c) =>
      c.read(billActionsControllerProvider(billId).notifier);

  group('post', () {
    test(
      'sends the shown net and the dialog key, then bumps both revisions',
      () async {
        when(
          () => bills.postBill(
            any(),
            confirmedNetAmount: any(named: 'confirmedNetAmount'),
            idempotencyKey: any(named: 'idempotencyKey'),
          ),
        ).thenAnswer((_) async => Right(posted));
        final c = listening();
        final bills0 = c.read(dataRevisionProvider(DataTopic.materialBills));
        final ledger0 = c.read(ledgerRevisionProvider);

        await notifier(c).post(Decimal.parse('5398'), key);

        verify(
          () => bills.postBill(
            billId,
            confirmedNetAmount: Decimal.parse('5398'),
            idempotencyKey: key,
          ),
        ).called(1);
        expect(c.read(billActionsControllerProvider(billId)).result, posted);
        expect(notifier(c).action, BillAction.post);
        expect(
          c.read(dataRevisionProvider(DataTopic.materialBills)),
          bills0 + 1,
        );
        expect(c.read(ledgerRevisionProvider), greaterThan(ledger0));
      },
    );

    test('a mismatch is kept as the failure and bumps nothing', () async {
      const failure = Failure.validation(
        message: 'Confirmed total 5398.00 does not match the calculated net.',
      );
      when(
        () => bills.postBill(
          any(),
          confirmedNetAmount: any(named: 'confirmedNetAmount'),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer((_) async => const Left(failure));
      final c = listening();
      final before = c.read(dataRevisionProvider(DataTopic.materialBills));

      await notifier(c).post(Decimal.parse('5398'), key);

      expect(c.read(billActionsControllerProvider(billId)).failure, failure);
      expect(c.read(dataRevisionProvider(DataTopic.materialBills)), before);
    });
  });

  group('recordReturn', () {
    test('sends the input with its key and reports the bill', () async {
      when(
        () => bills.recordReturn(
          any(),
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer((_) async => Right(posted));
      final c = listening();

      await notifier(c).recordReturn(returnInput, key);

      verify(
        () => bills.recordReturn(billId, returnInput, idempotencyKey: key),
      ).called(1);
      expect(c.read(billActionsControllerProvider(billId)).result, posted);
    });

    test('a second submit while one runs is ignored', () async {
      when(
        () => bills.recordReturn(
          any(),
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer((_) async => Right(posted));
      final c = listening();

      await Future.wait([
        notifier(c).recordReturn(returnInput, key),
        notifier(c).recordReturn(returnInput, key),
      ]);

      verify(
        () => bills.recordReturn(
          any(),
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).called(1);
    });
  });

  group('voidBill', () {
    test('sends the reason', () async {
      when(
        () => bills.voidBill(any(), reason: any(named: 'reason')),
      ).thenAnswer(
        (_) async => Right(billWith(status: MaterialBillStatus.voided)),
      );
      final c = listening();

      await notifier(c).voidBill('Duplicate bill');

      verify(() => bills.voidBill(billId, reason: 'Duplicate bill')).called(1);
    });
  });

  group('attach', () {
    test('picks images or PDFs and uploads every chosen file', () async {
      when(
        () => bills.addAttachments(any(), any()),
      ).thenAnswer((_) async => Right(bill));
      final c = listening();

      await notifier(c).attach();

      expect(picker.requests.single.kind, PickableFileKind.imageOrPdf);
      expect(picker.requests.single.allowMultiple, isTrue);
      final files =
          verify(
                () => bills.addAttachments(billId, captureAny()),
              ).captured.single
              as List<CaptureFile>;
      expect(files.map((f) => f.fileName), ['bill.pdf', 'page.jpg']);
      expect(files.first.contentType, 'application/pdf');
      expect(notifier(c).attachedCount, 2);
      expect(c.read(billActionsControllerProvider(billId)).result, bill);
    });

    test('a cancelled pick uploads nothing and stays idle', () async {
      picker.files = const [];
      final c = listening();

      await notifier(c).attach();

      verifyNever(() => bills.addAttachments(any(), any()));
      final state = c.read(billActionsControllerProvider(billId));
      expect(state.isRunning, isFalse);
      expect(state.failure, isNull);
      expect(state.result, isNull);
    });

    test('a refused upload is kept as the failure', () async {
      const failure = Failure.invalidState(
        message: 'A voided bill cannot receive attachments.',
      );
      when(
        () => bills.addAttachments(any(), any()),
      ).thenAnswer((_) async => const Left(failure));
      final c = listening();

      await notifier(c).attach();

      expect(c.read(billActionsControllerProvider(billId)).failure, failure);
    });
  });
}
