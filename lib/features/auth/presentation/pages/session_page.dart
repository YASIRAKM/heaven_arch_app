import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/auth/presentation/models/auth_labels.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/session_loading_view.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';

/// `/session`: shown while a saved session is restored. A failure keeps the
/// tokens and offers a retry, so being offline is not a sign-out. It also
/// offers Sign out, because the guard keeps every other screen behind this
/// one while the restore has failed (for example a 403 for an account with
/// no active membership), and that must not be a dead end.
class SessionPage extends ConsumerWidget {
  const SessionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    final controller = ref.read(sessionControllerProvider.notifier);
    return SessionLoadingView(
      errorTitle: session is SessionRestoreFailed
          ? AuthLabels.restoreFailedTitle(session.failure)
          : null,
      errorMessage: session is SessionRestoreFailed
          ? failureMessage(session.failure)
          : null,
      onRetry: controller.restore,
      onSignOut: controller.signOut,
    );
  }
}
