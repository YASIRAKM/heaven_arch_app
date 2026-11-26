import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/approve_quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/create_quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/reject_quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/update_quotation.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_mutation_state.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_queries.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotations_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quotation_mutation_controller.g.dart';

/// Runs quotation writes and reports progress, failure and the server's
/// saved quotation as state. One write at a time; a second call while one is
/// in flight is ignored, so a double tap cannot submit twice.
///
/// After a confirmed write it invalidates the project's list, every open
/// quotation detail and the project's closed state: approving can supersede
/// another version and revising can supersede its source. A refused write
/// (invalid state, project closed) also refreshes them, so the screen shows
/// the record as it now is.
///
/// Approve also changes project credit, the project ledger and the client
/// roll-up, which other features show. Their providers cannot be named from
/// here (features import each other's domain only), so approve and revise
/// bump the core `LedgerRevision` those reads watch.
@riverpod
class QuotationMutationController extends _$QuotationMutationController {
  @override
  QuotationMutationState build() => const QuotationMutationState();

  /// Clears the last result, for example when a new dialog opens.
  void reset() {
    if (!state.isRunning) state = const QuotationMutationState();
  }

  Future<Quotation?> create({
    required String projectId,
    required QuotationDraft draft,
  }) => _run(
    QuotationMutation.create,
    projectId,
    () => ref
        .read(createQuotationProvider)
        .call(CreateQuotationParams(projectId: projectId, draft: draft)),
  );

  Future<Quotation?> update({
    required String projectId,
    required String quotationId,
    required QuotationDraft draft,
  }) => _run(
    QuotationMutation.update,
    projectId,
    () => ref
        .read(updateQuotationProvider)
        .call(UpdateQuotationParams(quotationId: quotationId, draft: draft)),
  );

  Future<Quotation?> submit({
    required String projectId,
    required String quotationId,
  }) => _run(
    QuotationMutation.submit,
    projectId,
    () => ref.read(submitQuotationProvider).call(quotationId),
  );

  /// [idempotencyKey] belongs to one approval intent; the dialog reuses it
  /// when the user retries the same notes.
  Future<Quotation?> approve({
    required String projectId,
    required String quotationId,
    required IdempotencyKey idempotencyKey,
    String? notes,
  }) => _run(
    QuotationMutation.approve,
    projectId,
    () => ref
        .read(approveQuotationProvider)
        .call(
          ApproveQuotationParams(
            quotationId: quotationId,
            idempotencyKey: idempotencyKey,
            notes: notes,
          ),
        ),
  );

  Future<Quotation?> reject({
    required String projectId,
    required String quotationId,
    required String reason,
  }) => _run(
    QuotationMutation.reject,
    projectId,
    () => ref
        .read(rejectQuotationProvider)
        .call(RejectQuotationParams(quotationId: quotationId, reason: reason)),
  );

  Future<Quotation?> revise({
    required String projectId,
    required String quotationId,
  }) => _run(
    QuotationMutation.revise,
    projectId,
    () => ref.read(reviseQuotationProvider).call(quotationId),
  );

  Future<Quotation?> _run(
    QuotationMutation mutation,
    String projectId,
    FutureEither<Quotation> Function() action,
  ) async {
    if (state.isRunning) return null;
    state = QuotationMutationState(running: mutation);
    final result = await action();
    if (!ref.mounted) return null;
    return result.fold(
      (failure) {
        if (failure is InvalidStateFailure) _invalidate(projectId);
        state = QuotationMutationState(attempted: mutation, failure: failure);
        return null;
      },
      (quotation) {
        _invalidate(projectId);
        if (mutation == QuotationMutation.approve ||
            mutation == QuotationMutation.revise) {
          ref.read(ledgerRevisionProvider.notifier).bump();
        }
        state = QuotationMutationState(
          attempted: mutation,
          completed: mutation,
          result: quotation,
        );
        return quotation;
      },
    );
  }

  void _invalidate(String projectId) {
    ref
      ..invalidate(projectQuotationsProvider(projectId))
      ..invalidate(quotationDetailProvider)
      // PROJECT_CLOSED: re-read the project so the actions show it closed.
      ..invalidate(quotationProjectProvider(projectId));
  }
}
