// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app-wide session: restored on startup, ended by sign-out or by the
/// network layer (`SessionExpiry`). It publishes the member's role to
/// `currentUserRoleProvider`, which drives the shell's role visibility.

@ProviderFor(SessionController)
final sessionControllerProvider = SessionControllerProvider._();

/// The app-wide session: restored on startup, ended by sign-out or by the
/// network layer (`SessionExpiry`). It publishes the member's role to
/// `currentUserRoleProvider`, which drives the shell's role visibility.
final class SessionControllerProvider
    extends $NotifierProvider<SessionController, SessionState> {
  /// The app-wide session: restored on startup, ended by sign-out or by the
  /// network layer (`SessionExpiry`). It publishes the member's role to
  /// `currentUserRoleProvider`, which drives the shell's role visibility.
  SessionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionControllerHash();

  @$internal
  @override
  SessionController create() => SessionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionState>(value),
    );
  }
}

String _$sessionControllerHash() => r'213f7c4e0ff46756f946ab0515d42b376b0f79f1';

/// The app-wide session: restored on startup, ended by sign-out or by the
/// network layer (`SessionExpiry`). It publishes the member's role to
/// `currentUserRoleProvider`, which drives the shell's role visibility.

abstract class _$SessionController extends $Notifier<SessionState> {
  SessionState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<SessionState, SessionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SessionState, SessionState>,
              SessionState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
