import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';

/// A titled card of label and value rows, for read-only settings.
class SettingsSection extends StatelessWidget {
  const SettingsSection({
    required this.title,
    required this.rows,
    this.note,
    super.key,
  });

  final String title;
  final List<(String, String)> rows;

  /// A short explanation under the rows.
  final String? note;

  @override
  Widget build(BuildContext context) {
    final note = this.note;
    final muted = context.colorScheme.onSurfaceVariant;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            Semantics(
              header: true,
              child: Text(title, style: context.textTheme.titleMedium),
            ),
            for (final (label, value) in rows)
              Wrap(
                spacing: 12,
                runSpacing: 2,
                children: [
                  SizedBox(
                    width: 190,
                    child: Text(
                      label,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: muted,
                      ),
                    ),
                  ),
                  SelectableText(value, style: context.textTheme.bodyMedium),
                ],
              ),
            if (note != null)
              Text(
                note,
                style: context.textTheme.bodySmall?.copyWith(color: muted),
              ),
          ],
        ),
      ),
    );
  }
}
