import 'package:heavens_architecture/features/settlement/presentation/models/settlement_labels.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_data.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';

/// Wording for the finalize confirmation. The UX spec asks a confirmation to
/// name the record, the parties, the amount and the consequence.
abstract final class FinalizeSettlementCopy {
  static const title = 'Finalize settlement and close project?';

  static const confirmLabel = 'Finalize & close';

  static String message(SettlementViewData settlement) =>
      'Finalizing re-computes this snapshot from the project ledger, locks '
      'it, issues the closing certificate and closes '
      '${settlement.projectName}. New postings to the project are blocked '
      'until an Owner reopens it. No cash or ledger entry is posted.';

  static String summary(SettlementViewData settlement) =>
      '${settlement.displayNumber} · ${settlement.clientName} · '
      '${formatMoney(settlement.figures.netAmount)} '
      '${settlement.figures.direction.label.toLowerCase()}';
}
