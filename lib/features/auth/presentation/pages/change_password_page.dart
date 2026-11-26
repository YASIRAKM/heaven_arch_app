import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/auth/presentation/models/auth_labels.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/account_page_frame.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/change_password_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/change_password_view.dart';

/// `/account/password`.
class ChangePasswordPage extends ConsumerWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(changePasswordControllerProvider);
    return AccountPageFrame(
      title: 'Account',
      child: ChangePasswordView(
        isSubmitting: state.isSubmitting,
        isComplete: state.isDone,
        errorMessage: AuthLabels.formError(state.failure),
        fieldErrors: AuthLabels.fieldErrors(state.failure),
        onSubmit: ref.read(changePasswordControllerProvider.notifier).submit,
        onCancel: () =>
            context.canPop() ? context.pop() : context.go(AppRoutes.home),
        onSignInAgain: ref
            .read(sessionControllerProvider.notifier)
            .endAfterPasswordChange,
      ),
    );
  }
}
