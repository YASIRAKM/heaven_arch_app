import 'package:flutter/material.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// One receipt or salary advance, read-only, with its source links and the
/// actions the role may take (React "View receipt" / "View allocation").
/// The API has no detail endpoint for advances, so the page shows the row
/// it already loaded.
class AdvanceDetailDialog extends StatelessWidget {
  const AdvanceDetailDialog({
    required this.title,
    required this.statusLabel,
    required this.statusTone,
    required this.fields,
    required this.onClose,
    this.subtitle,
    this.actions = const [],
    super.key,
  });

  final String title;
  final String? subtitle;
  final String statusLabel;
  final StatusTone statusTone;
  final List<DetailField> fields;
  final List<ModuleAction> actions;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return ModuleDialogFrame(
      title: title,
      subtitle: subtitle,
      maxWidth: 540,
      onClose: onClose,
      actions: [
        for (final action in actions) ModuleActionButton(action: action),
        ModuleActionButton(
          action: ModuleAction(
            label: 'Close',
            emphasis: ModuleActionEmphasis.quiet,
            onPressed: onClose,
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          StatusBadge(label: statusLabel, tone: statusTone),
          DetailFieldList(fields: fields),
        ],
      ),
    );
  }
}
