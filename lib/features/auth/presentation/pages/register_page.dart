import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/auth/presentation/models/auth_labels.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/register_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/register_view.dart';

/// `/register`: create a business and its owner account.
class RegisterPage extends ConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(registerControllerProvider.select((s) => s.isDone), (_, done) {
      if (done) TextInput.finishAutofillContext();
    });
    final state = ref.watch(registerControllerProvider);
    return RegisterView(
      isSubmitting: state.isSubmitting,
      errorMessage: AuthLabels.fieldErrors(state.failure).isEmpty
          ? AuthLabels.formError(state.failure)
          : null,
      fieldErrors: AuthLabels.fieldErrors(state.failure),
      onSubmit: ref.read(registerControllerProvider.notifier).submit,
      onBackToSignIn: () => context.goNamed(AppRoutes.signInName),
    );
  }
}
