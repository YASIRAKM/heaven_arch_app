import 'package:heavens_architecture/features/auth/domain/entities/password_reset.dart';
import 'package:heavens_architecture/features/auth/presentation/models/reset_password_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_form_state.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reset_password_controller.g.dart';

/// Reset password form (emailed code and new password).
@riverpod
class ResetPasswordController extends _$ResetPasswordController {
  @override
  AuthFormState build() => const AuthFormState();

  Future<void> submit(ResetPasswordFormData data) async {
    if (state.isSubmitting) return;
    state = const AuthFormState(isSubmitting: true);
    final result = await ref.read(resetPasswordProvider)(
      PasswordReset(
        email: data.email,
        token: data.token,
        newPassword: data.newPassword,
      ),
    );
    if (!ref.mounted) return;
    await result.match(
      (failure) async => state = AuthFormState(failure: failure),
      (_) async {
        state = const AuthFormState(isDone: true);
      },
    );
  }
}
