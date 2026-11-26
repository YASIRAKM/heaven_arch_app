import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'data_revision.g.dart';

/// Record sets that more than one feature shows.
///
/// A feature may not invalidate another feature's providers (it would have to
/// import their wiring), so a writer bumps the topic and every reader that
/// shows those records watches it (F15).
enum DataTopic {
  /// The client directory: any create, edit, archive or delete. The
  /// projects owner picker watches it.
  clients(postsToLedger: false),

  /// Client names only (an edit). Project rows and details show the owner's
  /// name, so they watch this rather than [clients].
  clientNames(postsToLedger: false),

  /// Project records: lists, status counts and details.
  projects(postsToLedger: false),

  /// Settlement drafts and previews shown in the project workspace.
  settlements(postsToLedger: false),

  /// Material bills and captures, shown by the materials and bills modules.
  /// Bills post to vendor and project ledgers, so a bump also bumps
  /// [LedgerRevision], as the materials module's own signal used to.
  materialBills(postsToLedger: true)
  ;

  const DataTopic({required this.postsToLedger});

  /// Whether a change here can move money another module shows.
  final bool postsToLedger;
}

/// Revision counter per [DataTopic]. Reads watch it; writers call [bump]
/// after the server has confirmed a write, never optimistically.
@Riverpod(keepAlive: true)
class DataRevision extends _$DataRevision {
  @override
  int build(DataTopic topic) => 0;

  void bump() {
    state++;
    if (topic.postsToLedger) ref.read(ledgerRevisionProvider.notifier).bump();
  }
}
