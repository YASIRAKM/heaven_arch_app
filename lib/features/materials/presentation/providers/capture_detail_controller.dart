import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/confirm_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/confirm_capture.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/reject_capture.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/review_capture.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'capture_detail_controller.g.dart';

/// The capture on `/operations/materials/:captureId`.
@Riverpod(retry: noAutoRetry)
Future<Capture> captureDetail(Ref ref, String captureId) async {
  ref.watch(dataRevisionProvider(DataTopic.materialBills));
  return resultToFuture(await ref.watch(getCaptureProvider).call(captureId));
}

/// Which capture action is running or last finished.
enum CaptureAction { review, confirm, reject, reprocess }

/// Writes on one capture. Every success refreshes the capture, the lists
/// and the metrics through `DataRevision(materialBills)`; confirming also creates
/// a posted bill, which the bills screens pick up the same way.
@riverpod
class CaptureDetailController extends _$CaptureDetailController {
  CaptureAction? _action;

  /// The action [state] describes.
  CaptureAction? get action => _action;

  @override
  MutationState<Capture> build(String captureId) => const MutationState.idle();

  Future<void> saveReview(CaptureDraft fields) => _run(
    CaptureAction.review,
    () => ref
        .read(reviewCaptureProvider)
        .call(ReviewCaptureParams(captureId: captureId, fields: fields)),
  );

  /// Confirms with the reviewed net the user saw. The endpoint is not
  /// idempotent, so it is never retried automatically.
  Future<void> confirm(Decimal confirmedNetAmount) => _run(
    CaptureAction.confirm,
    () => ref
        .read(confirmCaptureProvider)
        .call(
          ConfirmCaptureParams(
            captureId: captureId,
            input: ConfirmCaptureInput(confirmedNetAmount: confirmedNetAmount),
          ),
        ),
  );

  Future<void> reject(String reason) => _run(
    CaptureAction.reject,
    () => ref
        .read(rejectCaptureProvider)
        .call(RejectCaptureParams(captureId: captureId, reason: reason)),
  );

  Future<void> reprocess() => _run(
    CaptureAction.reprocess,
    () => ref.read(reprocessCaptureProvider).call(captureId),
  );

  void reset() {
    _action = null;
    state = const MutationState.idle();
  }

  Future<void> _run(
    CaptureAction action,
    FutureEither<Capture> Function() call,
  ) async {
    if (state.isRunning) return;
    _action = action;
    state = state.running();
    final result = await call();
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => MutationState(failure: failure),
      (capture) => MutationState(result: capture),
    );
    if (result.isRight()) {
      ref.read(dataRevisionProvider(DataTopic.materialBills).notifier).bump();
    }
  }
}
