import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';

/// Loading, error and data for a section inside a scrolling page, sized to
/// its content (the shared state widgets centre themselves in the space they
/// get, which suits a full body but not a card in a list).
class InlineAsync<T> extends StatelessWidget {
  const InlineAsync({
    required this.value,
    required this.data,
    required this.onRetry,
    this.loadingMessage = 'Loading',
    super.key,
  });

  final AsyncValue<T> value;
  final Widget Function(BuildContext context, T data) data;
  final VoidCallback onRetry;
  final String loadingMessage;

  @override
  Widget build(BuildContext context) {
    final value = this.value;
    if (value.hasValue) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (value.isLoading)
            const LinearProgressIndicator(
              minHeight: 2,
              semanticsLabel: 'Refreshing',
            ),
          data(context, value.requireValue),
        ],
      );
    }
    if (value.hasError) {
      final error = value.error;
      return InlineMessage(
        message: asyncErrorMessage(error),
        actionLabel: isRetryable(error) ? 'Try again' : null,
        onAction: isRetryable(error) ? onRetry : null,
      );
    }
    return Semantics(
      liveRegion: true,
      label: loadingMessage,
      child: const Padding(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: LinearProgressIndicator(minHeight: 2),
      ),
    );
  }
}

/// A short message with an optional action, for empty or failed sections.
class InlineMessage extends StatelessWidget {
  const InlineMessage({
    required this.message,
    this.title,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String? title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    final actionLabel = this.actionLabel;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          if (title != null) Text(title, style: context.textTheme.titleSmall),
          Text(
            message,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          if (actionLabel != null && onAction != null)
            TextButton(onPressed: onAction, child: Text(actionLabel)),
        ],
      ),
    );
  }
}
