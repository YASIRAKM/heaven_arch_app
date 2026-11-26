import 'package:heavens_architecture/features/auth/presentation/providers/auth_form_state.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'forgot_password_controller.g.dart';

/// Forgot password form. Success reads the same whether or not the account
/// exists, as the server answers.
@riverpod
class ForgotPasswordController extends _$ForgotPasswordController {
  @override
  AuthFormState build() => const AuthFormState();

  Future<void> submit(String email) async {
    if (state.isSubmitting) return;
    state = const AuthFormState(isSubmitting: true);
    final result = await ref.read(requestPasswordResetProvider)(email);
    if (!ref.mounted) return;
    await result.match(
      (failure) async => state = AuthFormState(failure: failure),
      (_) async {
        state = AuthFormState(isDone: true, email: email);
      },
    );
  }
}
