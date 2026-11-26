import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings_draft.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/member_update.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/new_member.dart';
import 'package:heavens_architecture/features/business_settings/presentation/providers/business_settings_providers.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'business_settings_controllers.g.dart';

/// The business settings (`GET /business`, any member).
@Riverpod(retry: noAutoRetry)
class BusinessSettingsController extends _$BusinessSettingsController {
  @override
  Future<BusinessSettings> build() async => resultToFuture(
    await ref.watch(getBusinessSettingsProvider).call(const NoParams()),
  );
}

/// The member list (`GET /business/members`, Owner and Administrator).
@Riverpod(retry: noAutoRetry)
class BusinessMembersController extends _$BusinessMembersController {
  @override
  Future<List<BusinessMember>> build() async => resultToFuture(
    await ref.watch(getBusinessMembersProvider).call(const NoParams()),
  );
}

/// Saves the settings (`PUT /business`, Owner). Data holds the saved
/// settings once the server confirms; null until then.
@riverpod
class BusinessSettingsEditor extends _$BusinessSettingsEditor {
  @override
  AsyncValue<BusinessSettings?> build() => const AsyncData(null);

  Future<void> save(BusinessSettingsDraft draft) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref.read(updateBusinessSettingsProvider).call(draft);
    if (!ref.mounted) return;
    state = result.fold((failure) => AsyncError(failure, StackTrace.current), (
      saved,
    ) {
      ref.invalidate(businessSettingsControllerProvider);
      return AsyncData(saved);
    });
  }

  /// Clears a finished or failed save when its dialog closes.
  void reset() => state = const AsyncData(null);
}

/// Adds a member or changes one (Owner). Data holds the member the server
/// returned; null until then.
@riverpod
class MemberEditor extends _$MemberEditor {
  @override
  AsyncValue<BusinessMember?> build() => const AsyncData(null);

  Future<void> add(NewMember member) =>
      _run(() => ref.read(addBusinessMemberProvider).call(member));

  Future<void> change(MemberUpdate update) =>
      _run(() => ref.read(updateBusinessMemberProvider).call(update));

  /// Clears a finished or failed write when its dialog closes.
  void reset() => state = const AsyncData(null);

  Future<void> _run(
    Future<Either<Failure, BusinessMember>> Function() action,
  ) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await action();
    if (!ref.mounted) return;
    state = result.fold((failure) => AsyncError(failure, StackTrace.current), (
      member,
    ) {
      ref.invalidate(businessMembersControllerProvider);
      return AsyncData(member);
    });
  }
}
