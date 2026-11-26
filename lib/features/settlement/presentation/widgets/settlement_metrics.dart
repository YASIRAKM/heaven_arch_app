import 'package:heavens_architecture/features/settlement/presentation/models/settlement_figures_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_labels.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The four headline figures of a settlement, all from the server.
List<MetricData> settlementMetrics(SettlementFiguresViewData figures) => [
  MetricData(
    label: 'Contract value',
    value: formatMoneyCompact(figures.contractValue),
    note: 'Approved quotations + variations',
    icon: LucideIcons.fileText,
  ),
  MetricData(
    label: 'Total project cost',
    value: formatMoneyCompact(figures.totalProjectCost),
    note: 'Bills, labour, site and vehicle',
    icon: LucideIcons.clipboardCheck,
  ),
  MetricData(
    label: 'Net amount',
    value: formatMoneyCompact(figures.netAmount),
    note: figures.direction.label,
    icon: LucideIcons.scale,
    tone: MetricTone.warning,
  ),
  MetricData(
    label: 'Project margin',
    value: formatMoneyCompact(figures.projectMargin),
    note: 'Not a cash balance',
    icon: LucideIcons.badgeCheck,
    tone: MetricTone.positive,
  ),
];
