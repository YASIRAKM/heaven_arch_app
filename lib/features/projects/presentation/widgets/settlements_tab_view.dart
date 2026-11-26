import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/inline_async.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The workspace Settlements tab: the server's live settlement preview and
/// the saved settlement versions. Settlement reads are Owner/Administrator
/// only, so other roles see an explanation and no request is made.
/// Creating and finalizing belong to the Settlement module.
class SettlementsTabView extends StatelessWidget {
  const SettlementsTabView({
    required this.canView,
    required this.preview,
    required this.settlements,
    required this.onRetryPreview,
    required this.onRetrySettlements,
    required this.onOpen,
    this.onStart,
    this.startDisabledReason,
    super.key,
  });

  final bool canView;
  final AsyncValue<ProjectSettlement> preview;
  final AsyncValue<List<ProjectSettlement>> settlements;
  final VoidCallback onRetryPreview;
  final VoidCallback onRetrySettlements;
  final ValueChanged<ProjectSettlement> onOpen;
  final VoidCallback? onStart;
  final String? startDisabledReason;

  @override
  Widget build(BuildContext context) {
    if (!canView) {
      return const ModuleSectionList(
        children: [
          Callout(
            message: 'Settlements are available to owners and administrators.',
          ),
        ],
      );
    }
    return ModuleSectionList(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: ModuleActionButton(
            action: ModuleAction(
              label: 'Start settlement',
              icon: LucideIcons.badgeCheck,
              emphasis: ModuleActionEmphasis.primary,
              onPressed: onStart,
              disabledReason: onStart == null ? startDisabledReason : null,
            ),
          ),
        ),
        SurfaceCard(
          title: 'Live settlement preview',
          subtitle: 'Calculated by the server from the ledger; not saved',
          child: InlineAsync<ProjectSettlement>(
            value: preview,
            onRetry: onRetryPreview,
            loadingMessage: 'Loading preview',
            data: (context, s) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                DetailFieldList(
                  fields: [
                    DetailField(
                      label: 'Contract value',
                      value: formatMoney(s.contractValue),
                    ),
                    DetailField(
                      label: 'Client advances',
                      value: formatMoney(s.clientAdvances),
                    ),
                    DetailField(
                      label: 'Prior settlements',
                      value: formatMoney(s.priorSettlements),
                    ),
                    DetailField(
                      label: 'Total project cost',
                      value: formatMoney(s.totalProjectCost),
                    ),
                    DetailField(
                      label: 'Net amount',
                      value:
                          '${formatMoney(s.netAmount)} · ${s.direction.label}',
                    ),
                  ],
                ),
                Callout(message: s.rule),
              ],
            ),
          ),
        ),
        SurfaceCard(
          title: 'Saved settlements',
          subtitle: 'Drafts, finalized and superseded versions',
          child: InlineAsync<List<ProjectSettlement>>(
            value: settlements,
            onRetry: onRetrySettlements,
            loadingMessage: 'Loading settlements',
            data: (context, list) => list.isEmpty
                ? const InlineMessage(
                    title: 'No settlements yet',
                    message:
                        'A finalized settlement closes the project; only an '
                        'owner can reopen it.',
                  )
                : Column(
                    children: [
                      for (final s in list)
                        ListTile(
                          key: ValueKey(s.id ?? 'v${s.version}'),
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            '${s.settlementNumber ?? 'Settlement'} · '
                            'v${s.version}',
                          ),
                          subtitle: Text(
                            '${formatDate(s.settlementDate)} · '
                            '${formatMoney(s.netAmount)} · '
                            '${s.direction.label}',
                          ),
                          trailing: StatusBadge(
                            label: s.status.label,
                            tone: s.status.tone,
                          ),
                          onTap: s.id == null ? null : () => onOpen(s),
                        ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
