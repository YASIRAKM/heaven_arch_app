// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_mutation_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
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

@ProviderFor(QuotationMutationController)
final quotationMutationControllerProvider =
    QuotationMutationControllerProvider._();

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
final class QuotationMutationControllerProvider
    extends
        $NotifierProvider<QuotationMutationController, QuotationMutationState> {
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
  QuotationMutationControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quotationMutationControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quotationMutationControllerHash();

  @$internal
  @override
  QuotationMutationController create() => QuotationMutationController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuotationMutationState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuotationMutationState>(value),
    );
  }
}

String _$quotationMutationControllerHash() =>
    r'87369ccf517a6596e0aa6890aa086c360af3c4a5';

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

abstract class _$QuotationMutationController
    extends $Notifier<QuotationMutationState> {
  QuotationMutationState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<QuotationMutationState, QuotationMutationState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<QuotationMutationState, QuotationMutationState>,
              QuotationMutationState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
