import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';

/// The user-facing text for an error from an `AsyncValue`. Controllers throw
/// [Failure]s; anything else is unexpected and gets generic text.
String asyncErrorMessage(Object? error) =>
    error is Failure ? failureMessage(error) : 'Something went wrong.';

/// Whether retrying can help. Not found and forbidden will not change on a
/// retry, so the user gets a way back instead (`wiring.md`).
bool isRetryable(Object? error) =>
    error is! NotFoundFailure && error is! ForbiddenFailure;

/// Whether data on screen is being refreshed, or a refresh failed.
@immutable
final class RefreshStatus {
  const RefreshStatus({this.isRefreshing = false, this.error});

  final bool isRefreshing;

  /// The failed refresh's error while older data stays on screen.
  final Object? error;
}

/// Renders loading, error and data for one `AsyncValue`.
///
/// Once there is data it stays on screen through a refresh or a failed
/// refresh; [data] receives a [RefreshStatus] to show that.
class AsyncValueView<T> extends StatelessWidget {
  const AsyncValueView({
    required this.value,
    required this.data,
    this.onRetry,
    this.onBack,
    this.backLabel = 'Back',
    this.loadingMessage = 'Loading',
    this.errorTitle = 'Could not load this',
    super.key,
  });

  final AsyncValue<T> value;
  final Widget Function(BuildContext context, T data, RefreshStatus status)
  data;
  final VoidCallback? onRetry;

  /// Offered instead of retry when the record is missing or not allowed.
  final VoidCallback? onBack;
  final String backLabel;
  final String loadingMessage;
  final String errorTitle;

  @override
  Widget build(BuildContext context) {
    final value = this.value;
    if (value.hasValue) {
      return data(
        context,
        value.requireValue,
        RefreshStatus(
          isRefreshing: value.isLoading,
          error: value.hasError ? value.error : null,
        ),
      );
    }
    if (value.hasError) {
      final error = value.error;
      final retryable = isRetryable(error);
      return ErrorState(
        title: retryable ? errorTitle : 'Not available',
        message: asyncErrorMessage(error),
        retryLabel: retryable ? 'Try again' : backLabel,
        onRetry: retryable ? onRetry : onBack,
      );
    }
    return LoadingState(message: loadingMessage);
  }
}
