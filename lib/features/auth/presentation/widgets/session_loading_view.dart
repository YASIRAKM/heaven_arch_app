import 'package:flutter/material.dart';
import 'package:heavens_architecture/shared/widgets/brand_lockup.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';

/// Shown while a saved session is restored at startup. With [errorMessage]
/// set it offers a retry, so being offline does not force a new sign-in,
/// and a sign-out, so a failure the retry cannot fix is not a dead end.
class SessionLoadingView extends StatelessWidget {
  const SessionLoadingView({
    this.errorTitle,
    this.errorMessage,
    this.onRetry,
    this.onSignOut,
    super.key,
  });

  /// Defaults to the connection wording when not given.
  final String? errorTitle;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    final error = errorMessage;
    final signOut = onSignOut;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 32, left: 16, right: 16),
              child: BrandLockup(),
            ),
            Expanded(
              child: error == null
                  ? const LoadingState(message: 'Signing you in')
                  : ErrorState(
                      title: errorTitle ?? 'Could not reach WorkLedger',
                      message: error,
                      onRetry: onRetry,
                    ),
            ),
            if (error != null && signOut != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                child: TextButton(
                  onPressed: signOut,
                  child: const Text('Sign out'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
