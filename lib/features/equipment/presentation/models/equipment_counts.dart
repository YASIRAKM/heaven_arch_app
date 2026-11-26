import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';

/// Active record counts per kind, for the metrics and tab counts.
@immutable
final class EquipmentCounts {
  const EquipmentCounts({
    required this.equipment,
    required this.overheads,
    required this.siteExpenses,
  });

  final int equipment;
  final int overheads;
  final int siteExpenses;

  int of(AssetExpenseKind kind) => switch (kind) {
    AssetExpenseKind.asset => equipment,
    AssetExpenseKind.overhead => overheads,
    AssetExpenseKind.siteExpense => siteExpenses,
    AssetExpenseKind.unknown => 0,
  };
}
