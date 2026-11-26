import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_direction_view.dart';

/// The server-calculated settlement figures (`SettlementDto` amounts). The
/// View shows them; it never recalculates them, because the settlement is a
/// source calculation, never a manual total (UX §4.15).
@immutable
final class SettlementFiguresViewData {
  const SettlementFiguresViewData({
    required this.approvedQuotations,
    required this.approvedVariations,
    required this.contractValue,
    required this.clientAdvances,
    required this.materialCostNet,
    required this.laborAllocated,
    required this.siteExpenses,
    required this.vehicleCosts,
    required this.totalProjectCost,
    required this.priorSettlements,
    required this.netAmount,
    required this.direction,
    required this.projectMargin,
    required this.rule,
  });

  final Decimal approvedQuotations;
  final Decimal approvedVariations;
  final Decimal contractValue;
  final Decimal clientAdvances;
  final Decimal materialCostNet;
  final Decimal laborAllocated;
  final Decimal siteExpenses;
  final Decimal vehicleCosts;
  final Decimal totalProjectCost;
  final Decimal priorSettlements;
  final Decimal netAmount;
  final SettlementDirectionView direction;
  final Decimal projectMargin;

  /// The server's statement of the arithmetic (`SettlementService.Rule`).
  final String rule;
}
