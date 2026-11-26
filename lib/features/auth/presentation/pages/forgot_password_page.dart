import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/auth/presentation/models/auth_labels.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/forgot_password_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/forgot_password_view.dart';

/// `/forgot-password`.
class ForgotPasswordPage extends ConsumerWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(forgotPasswordControllerProvider);
    return ForgotPasswordView(
      isSubmitting: state.isSubmitting,
      isSent: state.isDone,
      errorMessage: AuthLabels.formError(state.failure),
      fieldErrors: AuthLabels.fieldErrors(state.failure),
      onSubmit: ref.read(forgotPasswordControllerProvider.notifier).submit,
      // The email only prefills the next form; it stays out of the URL, so
      // after a web refresh the field is simply empty.
      onEnterCode: () =>
          context.goNamed(AppRoutes.resetPasswordName, extra: state.email),
      onBackToSignIn: () => context.goNamed(AppRoutes.signInName),
    );
  }
}
