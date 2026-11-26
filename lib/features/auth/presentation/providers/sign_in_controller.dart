import 'package:heavens_architecture/features/auth/domain/entities/sign_in_credentials.dart';
import 'package:heavens_architecture/features/auth/presentation/models/sign_in_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_form_state.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_providers.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sign_in_controller.g.dart';

/// Sign-in form. On success the session loads the account and the router
/// guard leaves the sign-in screen.
@riverpod
class SignInController extends _$SignInController {
  @override
  AuthFormState build() => const AuthFormState();

  Future<void> submit(SignInFormData data) async {
    if (state.isSubmitting) return;
    state = const AuthFormState(isSubmitting: true);
    final result = await ref.read(signInProvider)(
      SignInCredentials(email: data.email, password: data.password),
    );
    if (!ref.mounted) return;
    await result.match(
      (failure) async => state = AuthFormState(failure: failure),
      (_) async {
        // Done first, so the page can commit autofill before it unmounts.
        state = const AuthFormState(isSubmitting: true, isDone: true);
        await ref.read(sessionControllerProvider.notifier).establish();
      },
    );
  }
}
