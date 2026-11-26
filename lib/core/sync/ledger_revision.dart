import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ledger_revision.g.dart';

/// App-wide "money changed" signal.
///
/// A write in one module (a receipt, an advance, a payroll payment, a cash
/// entry, a bill, a settlement) changes figures that other modules show:
/// project credit and ledger, client roll-ups, the cashbook, vendor
/// statements and reports. Features may not invalidate each other's
/// providers, so instead every read that shows ledger-derived money watches
/// this counter, and every successful money or ledger write calls [bump].
/// Open screens then reload from the server; nothing is computed locally.
@Riverpod(keepAlive: true)
class LedgerRevision extends _$LedgerRevision {
  @override
  int build() => 0;

  /// Call after the server has confirmed a write that moves money or posts
  /// to a ledger. Never call it optimistically.
  void bump() => state++;
}
