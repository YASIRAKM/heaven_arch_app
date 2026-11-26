import 'package:flutter/material.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// A secondary read (period totals, counts, project names) that failed. The
/// main content stays on screen; this says what is missing and why, with a
/// retry when retrying can help (not for forbidden or not found).
class LoadNotice extends StatelessWidget {
  const LoadNotice({
    required this.subject,
    required this.error,
    required this.retryLabel,
    required this.onRetry,
    super.key,
  });

  /// What could not be loaded, as a sentence start ("Period totals").
  final String subject;
  final Object? error;
  final String retryLabel;

  /// Null hides the button, for a section whose retry lives elsewhere.
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final retry = onRetry;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Callout(
          tone: CalloutTone.danger,
          message: '$subject could not be loaded. ${asyncErrorMessage(error)}',
        ),
        if (retry != null && isRetryable(error))
          TextButton.icon(
            onPressed: retry,
            icon: const Icon(LucideIcons.rotateCw, size: 16),
            label: Text(retryLabel),
          ),
      ],
    );
  }
}
