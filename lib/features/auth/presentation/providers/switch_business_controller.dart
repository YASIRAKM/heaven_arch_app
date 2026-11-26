import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/auth_providers.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'switch_business_controller.g.dart';

/// A switch in flight ([switchingId]) or the last failure.
final class SwitchBusinessState {
  const SwitchBusinessState({this.switchingId, this.failure});

  final String? switchingId;
  final Failure? failure;
}

/// Switches the session to another membership, then reloads the account.
@riverpod
class SwitchBusinessController extends _$SwitchBusinessController {
  @override
  SwitchBusinessState build() => const SwitchBusinessState();

  Future<void> select(String businessId) async {
    if (state.switchingId != null) return;
    state = SwitchBusinessState(switchingId: businessId);
    final result = await ref.read(switchBusinessProvider)(businessId);
    if (!ref.mounted) return;
    await result.match(
      (failure) async => state = SwitchBusinessState(failure: failure),
      (_) => ref.read(sessionControllerProvider.notifier).reloadAfterSwitch(),
    );
  }
}
