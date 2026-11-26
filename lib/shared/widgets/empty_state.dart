import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Shown when there is nothing to list. The caller supplies different copy
/// for "nothing yet" and "no match", which the spec keeps distinct.
class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.title,
    required this.message,
    this.icon = LucideIcons.fileText,
    this.action,
    super.key,
  });

  final String title;
  final String message;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final action = this.action;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: ExcludeSemantics(
                  child: Icon(icon, size: 18, color: scheme.onSurfaceVariant),
                ),
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: context.textTheme.titleSmall,
              ),
              Text(
                message,
                textAlign: TextAlign.center,
                style: context.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              if (action != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: action,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
