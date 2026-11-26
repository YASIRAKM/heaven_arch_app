import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/auth/presentation/models/auth_labels.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/reset_password_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/reset_password_view.dart';

/// `/reset-password`. [initialEmail] comes from the forgot password step
/// when there was one.
class ResetPasswordPage extends ConsumerWidget {
  const ResetPasswordPage({this.initialEmail, super.key});

  final String? initialEmail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(resetPasswordControllerProvider);
    return ResetPasswordView(
      initialEmail: initialEmail ?? '',
      isSubmitting: state.isSubmitting,
      isComplete: state.isDone,
      errorMessage: AuthLabels.formError(state.failure),
      fieldErrors: AuthLabels.fieldErrors(state.failure),
      onSubmit: ref.read(resetPasswordControllerProvider.notifier).submit,
      onRequestNewCode: () => context.goNamed(AppRoutes.forgotPasswordName),
      onBackToSignIn: () => context.goNamed(AppRoutes.signInName),
    );
  }
}
