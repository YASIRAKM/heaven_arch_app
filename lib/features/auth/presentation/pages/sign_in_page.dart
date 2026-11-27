import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/config/app_config.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/auth/presentation/models/auth_labels.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/sign_in_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/sign_in_view.dart';

/// `/sign-in`. The router guard leaves this screen once the session is
/// active, returning to `?from=`.
class SignInPage extends ConsumerWidget {
  const SignInPage({super.key});

  // Seeded development login from `HeavenArchitecture/docs/api/endpoints.md`.
  static const _devSampleEmail = 'owner@heavenarchitecture.local';
  static const _devSamplePassword = 'Owner@12345';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(signInControllerProvider.select((s) => s.isDone), (_, done) {
      // Only a confirmed sign-in offers the password for saving.
      if (done) TextInput.finishAutofillContext();
    });
    final state = ref.watch(signInControllerProvider);
    final reason = ref.watch(
      sessionControllerProvider.select(
        (s) => s is SessionSignedOut ? s.reason : null,
      ),
    );
    final prefillDev =
        kDebugMode && ref.watch(appConfigProvider).flavor == AppFlavor.dev;
    return SignInView(
      initialEmail: prefillDev ? _devSampleEmail : null,
      initialPassword: prefillDev ? _devSamplePassword : null,
      isSubmitting: state.isSubmitting,
      errorMessage: AuthLabels.formError(state.failure),
      fieldErrors: AuthLabels.fieldErrors(state.failure),
      noticeMessage: AuthLabels.signOutNotice(reason),
      onSubmit: ref.read(signInControllerProvider.notifier).submit,
      onForgotPassword: () => context.goNamed(AppRoutes.forgotPasswordName),
      onCreateBusiness: () => context.goNamed(AppRoutes.registerName),
    );
  }
}
