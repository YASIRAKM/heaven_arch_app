import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/error/failures.dart';

part 'auth_form_state.freezed.dart';

/// State of one auth form: in flight, failed, or done. The form keeps the
/// person's input itself, so a failure never clears it.
@freezed
abstract class AuthFormState with _$AuthFormState {
  const factory AuthFormState({
    @Default(false) bool isSubmitting,
    @Default(false) bool isDone,
    Failure? failure,

    /// The email a reset code was requested for, to prefill the next step.
    String? email,
  }) = _AuthFormState;
}
