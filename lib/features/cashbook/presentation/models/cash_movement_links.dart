import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_direction_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_view_mapper.dart';

/// How a movement relates to the one being viewed. Every link comes from
/// ids the API returns on `CashbookEntryDto`: `sourceType` + `sourceId`
/// (one payment or transfer; `LedgerPostingService.PostCash`) and
/// `reversesEntryId` (`LedgerPostingService.ReverseSourceAsync`).
enum CashMovementRelation {
  /// The entry this one reverses (`reversesEntryId`).
  reversedEntry,

  /// The entry that reverses this one.
  reversal,

  /// The other leg of an account transfer (same `CashTransfer` source id).
  transferLeg,

  /// Another movement posted by the same payment or record.
  sameSource
  ;

  String get label => switch (this) {
    CashMovementRelation.reversedEntry => 'Reversed entry',
    CashMovementRelation.reversal => 'Reversal',
    CashMovementRelation.transferLeg => 'Other side of transfer',
    CashMovementRelation.sameSource => 'Same source',
  };
}

/// A movement linked to the one being viewed, as the details dialog lists
/// it.
@immutable
final class CashLinkedMovementViewData {
  const CashLinkedMovementViewData({
    required this.id,
    required this.relation,
    required this.date,
    required this.accountName,
    required this.direction,
    required this.amount,
  });

  final String id;
  final CashMovementRelation relation;

  /// Date-only.
  final DateTime date;
  final String accountName;
  final CashDirectionView direction;
  final Decimal amount;
}

/// The movements in [loaded] linked to [entry], in the server's order.
/// Only the loaded period is searched: the API has no entry GET and no
/// source filter, so a linked movement outside the period is not listed.
List<CashLinkedMovementViewData> linkedCashMovements(
  CashbookEntry entry,
  List<CashbookEntry> loaded,
) => [
  for (final other in loaded)
    if (other.id != entry.id)
      if (_relation(entry, other) case final relation?)
        CashLinkedMovementViewData(
          id: other.id,
          relation: relation,
          date: other.entryDate,
          accountName: other.accountName,
          direction: cashDirectionView(other.direction),
          amount: other.amount,
        ),
];

CashMovementRelation? _relation(CashbookEntry entry, CashbookEntry other) {
  if (entry.reversesEntryId == other.id) {
    return CashMovementRelation.reversedEntry;
  }
  if (other.reversesEntryId == entry.id) return CashMovementRelation.reversal;
  if (other.sourceType != entry.sourceType ||
      other.sourceId != entry.sourceId) {
    return null;
  }
  // A reversal of a sibling (for example of the other transfer leg) shares
  // the source but is reached from that sibling, not listed here.
  if (other.isReversal != entry.isReversal) return null;
  return entry.sourceType == CashSourceTypes.transfer
      ? CashMovementRelation.transferLeg
      : CashMovementRelation.sameSource;
}

/// The movement a payment handoff (`?sourceType=&sourceId=`) opens. A
/// voided payment has its original movement and a reversal with the same
/// source; the original is preferred, and the reversal is reached from it.
/// When only the reversal falls in the period, it is returned.
CashbookEntry? handoffCashMovement(
  List<CashbookEntry> loaded, {
  required String sourceType,
  required String sourceId,
}) {
  final matches = [
    for (final e in loaded)
      if (e.sourceType == sourceType && e.sourceId == sourceId) e,
  ];
  return matches.where((e) => !e.isReversal).firstOrNull ?? matches.firstOrNull;
}
