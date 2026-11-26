import 'package:heavens_architecture/features/auth/domain/entities/password_change.dart';
import 'package:heavens_architecture/features/auth/presentation/models/change_password_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_form_state.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_providers.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'change_password_controller.g.dart';

/// Change password form. Success revokes every session and the repository
/// clears the local tokens, so the session ends at once: an active session
/// with no tokens would leave the shell up while every request fails. The
/// router guard then shows sign-in with the password-changed notice.
@riverpod
class ChangePasswordController extends _$ChangePasswordController {
  @override
  AuthFormState build() => const AuthFormState();

  Future<void> submit(ChangePasswordFormData data) async {
    if (state.isSubmitting) return;
    state = const AuthFormState(isSubmitting: true);
    final result = await ref.read(changePasswordProvider)(
      PasswordChange(
        currentPassword: data.currentPassword,
        newPassword: data.newPassword,
      ),
    );
    if (!ref.mounted) return;
    await result.match(
      (failure) async => state = AuthFormState(failure: failure),
      (_) async {
        state = const AuthFormState(isDone: true);
        ref.read(sessionControllerProvider.notifier).endAfterPasswordChange();
      },
    );
  }
}
