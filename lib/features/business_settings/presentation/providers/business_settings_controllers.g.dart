// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_settings_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The business settings (`GET /business`, any member).

@ProviderFor(BusinessSettingsController)
final businessSettingsControllerProvider =
    BusinessSettingsControllerProvider._();

/// The business settings (`GET /business`, any member).
final class BusinessSettingsControllerProvider
    extends
        $AsyncNotifierProvider<BusinessSettingsController, BusinessSettings> {
  /// The business settings (`GET /business`, any member).
  BusinessSettingsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'businessSettingsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$businessSettingsControllerHash();

  @$internal
  @override
  BusinessSettingsController create() => BusinessSettingsController();
}

String _$businessSettingsControllerHash() =>
    r'1348b6963b4977c26397596dd056dc3797cbda99';

/// The business settings (`GET /business`, any member).

abstract class _$BusinessSettingsController
    extends $AsyncNotifier<BusinessSettings> {
  FutureOr<BusinessSettings> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<BusinessSettings>, BusinessSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<BusinessSettings>, BusinessSettings>,
              AsyncValue<BusinessSettings>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// The member list (`GET /business/members`, Owner and Administrator).

@ProviderFor(BusinessMembersController)
final businessMembersControllerProvider = BusinessMembersControllerProvider._();

/// The member list (`GET /business/members`, Owner and Administrator).
final class BusinessMembersControllerProvider
    extends
        $AsyncNotifierProvider<
          BusinessMembersController,
          List<BusinessMember>
        > {
  /// The member list (`GET /business/members`, Owner and Administrator).
  BusinessMembersControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'businessMembersControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$businessMembersControllerHash();

  @$internal
  @override
  BusinessMembersController create() => BusinessMembersController();
}

String _$businessMembersControllerHash() =>
    r'5375bf49fb7b9197f1d283b7d32d904572b6e35c';

/// The member list (`GET /business/members`, Owner and Administrator).

abstract class _$BusinessMembersController
    extends $AsyncNotifier<List<BusinessMember>> {
  FutureOr<List<BusinessMember>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<BusinessMember>>, List<BusinessMember>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<BusinessMember>>,
                List<BusinessMember>
              >,
              AsyncValue<List<BusinessMember>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Saves the settings (`PUT /business`, Owner). Data holds the saved
/// settings once the server confirms; null until then.

@ProviderFor(BusinessSettingsEditor)
final businessSettingsEditorProvider = BusinessSettingsEditorProvider._();

/// Saves the settings (`PUT /business`, Owner). Data holds the saved
/// settings once the server confirms; null until then.
final class BusinessSettingsEditorProvider
    extends
        $NotifierProvider<
          BusinessSettingsEditor,
          AsyncValue<BusinessSettings?>
        > {
  /// Saves the settings (`PUT /business`, Owner). Data holds the saved
  /// settings once the server confirms; null until then.
  BusinessSettingsEditorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'businessSettingsEditorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$businessSettingsEditorHash();

  @$internal
  @override
  BusinessSettingsEditor create() => BusinessSettingsEditor();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<BusinessSettings?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<BusinessSettings?>>(
        value,
      ),
    );
  }
}

String _$businessSettingsEditorHash() =>
    r'4ee4c667ee49ca988b13a129f78e54d19311e965';

/// Saves the settings (`PUT /business`, Owner). Data holds the saved
/// settings once the server confirms; null until then.

abstract class _$BusinessSettingsEditor
    extends $Notifier<AsyncValue<BusinessSettings?>> {
  AsyncValue<BusinessSettings?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<BusinessSettings?>,
              AsyncValue<BusinessSettings?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<BusinessSettings?>,
                AsyncValue<BusinessSettings?>
              >,
              AsyncValue<BusinessSettings?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Adds a member or changes one (Owner). Data holds the member the server
/// returned; null until then.

@ProviderFor(MemberEditor)
final memberEditorProvider = MemberEditorProvider._();

/// Adds a member or changes one (Owner). Data holds the member the server
/// returned; null until then.
final class MemberEditorProvider
    extends $NotifierProvider<MemberEditor, AsyncValue<BusinessMember?>> {
  /// Adds a member or changes one (Owner). Data holds the member the server
  /// returned; null until then.
  MemberEditorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'memberEditorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$memberEditorHash();

  @$internal
  @override
  MemberEditor create() => MemberEditor();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<BusinessMember?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<BusinessMember?>>(value),
    );
  }
}

String _$memberEditorHash() => r'0a3bb6adbfb5d4b622f773e8cc2a74f64d9e25fc';

/// Adds a member or changes one (Owner). Data holds the member the server
/// returned; null until then.

abstract class _$MemberEditor extends $Notifier<AsyncValue<BusinessMember?>> {
  AsyncValue<BusinessMember?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<BusinessMember?>, AsyncValue<BusinessMember?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<BusinessMember?>,
                AsyncValue<BusinessMember?>
              >,
              AsyncValue<BusinessMember?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
