import 'package:heavens_architecture/features/auth/domain/entities/registration.dart';
import 'package:heavens_architecture/features/auth/presentation/models/register_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_form_state.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_providers.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'register_controller.g.dart';

/// Create business form. The new owner is signed in on success.
@riverpod
class RegisterController extends _$RegisterController {
  @override
  AuthFormState build() => const AuthFormState();

  Future<void> submit(RegisterFormData data) async {
    if (state.isSubmitting) return;
    state = const AuthFormState(isSubmitting: true);
    final result = await ref.read(registerProvider)(
      Registration(
        businessName: data.businessName,
        fullName: data.fullName,
        email: data.email,
        password: data.password,
        phone: data.phone,
      ),
    );
    if (!ref.mounted) return;
    await result.match(
      (failure) async => state = AuthFormState(failure: failure),
      (_) async {
        state = const AuthFormState(isSubmitting: true, isDone: true);
        await ref.read(sessionControllerProvider.notifier).establish();
      },
    );
  }
}
