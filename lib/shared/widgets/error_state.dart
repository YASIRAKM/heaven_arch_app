import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Full-area failure with an optional retry. For a failed action on a form,
/// use a danger `Callout` so the user's input stays on screen.
class ErrorState extends StatelessWidget {
  const ErrorState({
    required this.message,
    this.title = 'Could not load this',
    this.retryLabel = 'Try again',
    this.onRetry,
    super.key,
  });

  final String title;
  final String message;
  final String retryLabel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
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
                  color: scheme.errorContainer,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: ExcludeSemantics(
                  child: Icon(
                    LucideIcons.circleAlert,
                    size: 18,
                    color: scheme.error,
                  ),
                ),
              ),
              Semantics(
                container: true,
                liveRegion: true,
                child: Column(
                  spacing: 6,
                  children: [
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
                  ],
                ),
              ),
              if (onRetry != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: OutlinedButton(
                    onPressed: onRetry,
                    child: Text(retryLabel),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
