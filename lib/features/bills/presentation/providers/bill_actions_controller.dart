import 'package:decimal/decimal.dart';
import 'package:fpdart/fpdart.dart' show Either, Left;
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/file_picker_service.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_file.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return_input.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/attach_material_bill_files.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/post_material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/record_material_return.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/void_material_bill.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bill_actions_controller.g.dart';

/// Which bill action is running or last finished.
enum BillAction { review, post, voidBill, recordReturn, attach }

/// Writes on one bill: mark reviewed, post with the confirmed net, void,
/// record a return and attach source files. Every success bumps
/// `DataRevision(materialBills)`, which refreshes this bill, both modules'
/// lists and metrics, and (through `LedgerRevision`) the vendor, project,
/// cashbook, settlement and report reads. A failure is never retried
/// automatically; post and returns carry the dialog's idempotency key so a
/// user retry cannot write twice.
@riverpod
class BillActionsController extends _$BillActionsController {
  BillAction? _action;

  /// The action [state] describes.
  BillAction? get action => _action;

  /// Files the last successful [attach] uploaded, for the page's message.
  int _attachedCount = 0;
  int get attachedCount => _attachedCount;

  @override
  MutationState<MaterialBill> build(String billId) =>
      const MutationState.idle();

  Future<void> review() => _run(
    BillAction.review,
    () => ref.read(reviewMaterialBillProvider).call(billId),
  );

  /// Posts the bill (`POST /material-bills/{id}/post`). [confirmedNetAmount]
  /// is the net the user saw; the server refuses it unless it equals its
  /// own net.
  Future<void> post(
    Decimal confirmedNetAmount,
    IdempotencyKey idempotencyKey,
  ) => _run(
    BillAction.post,
    () => ref
        .read(postMaterialBillProvider)
        .call(
          PostMaterialBillParams(
            billId: billId,
            confirmedNetAmount: confirmedNetAmount,
            idempotencyKey: idempotencyKey,
          ),
        ),
  );

  /// Voids the bill. For a posted bill the server reverses the bill and every
  /// return in both ledgers.
  Future<void> voidBill(String reason) => _run(
    BillAction.voidBill,
    () => ref
        .read(voidMaterialBillProvider)
        .call(VoidMaterialBillParams(billId: billId, reason: reason)),
  );

  /// Records goods returned against a posted bill.
  Future<void> recordReturn(
    MaterialReturnInput input,
    IdempotencyKey idempotencyKey,
  ) => _run(
    BillAction.recordReturn,
    () => ref
        .read(recordMaterialReturnProvider)
        .call(
          RecordMaterialReturnParams(
            billId: billId,
            input: input,
            idempotencyKey: idempotencyKey,
          ),
        ),
  );

  /// Lets the user choose bill photos or PDFs, then attaches them. A
  /// cancelled pick changes nothing.
  Future<void> attach() async {
    if (state.isRunning) return;
    _action = BillAction.attach;
    state = state.running();
    final picker = ref.read(filePickerServiceProvider);
    final picked = await guard(
      () => picker.pickFiles(
        kind: PickableFileKind.imageOrPdf,
        allowMultiple: true,
      ),
    );
    if (!ref.mounted) return;
    if (picked case Left(:final value)) {
      state = MutationState(failure: value);
      return;
    }
    final files = picked.getOrElse((_) => const []);
    if (files.isEmpty) {
      _action = null;
      state = const MutationState.idle();
      return;
    }
    final result = await ref
        .read(attachMaterialBillFilesProvider)
        .call(
          AttachMaterialBillFilesParams(
            billId: billId,
            files: [
              for (final file in files)
                CaptureFile(
                  fileName: file.fileName,
                  bytes: file.bytes,
                  contentType: file.contentType,
                ),
            ],
          ),
        );
    if (!ref.mounted) return;
    _attachedCount = files.length;
    _finish(result);
  }

  void reset() {
    _action = null;
    state = const MutationState.idle();
  }

  Future<void> _run(
    BillAction action,
    FutureEither<MaterialBill> Function() call,
  ) async {
    if (state.isRunning) return;
    _action = action;
    state = state.running();
    final result = await call();
    if (!ref.mounted) return;
    _finish(result);
  }

  void _finish(Either<Failure, MaterialBill> result) {
    state = result.fold(
      (failure) => MutationState(failure: failure),
      (bill) => MutationState(result: bill),
    );
    if (result.isRight()) {
      ref.read(dataRevisionProvider(DataTopic.materialBills).notifier).bump();
    }
  }
}
