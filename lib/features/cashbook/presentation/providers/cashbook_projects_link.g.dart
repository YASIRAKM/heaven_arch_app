// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cashbook_projects_link.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Projects repository as Cashbook sees it (`F15` composition root).
/// Bound in `featureBindings`; isolated tests may leave it null to omit
/// project choices when recording a manual cash movement.

@ProviderFor(cashbookProjectsRepository)
final cashbookProjectsRepositoryProvider =
    CashbookProjectsRepositoryProvider._();

/// Projects repository as Cashbook sees it (`F15` composition root).
/// Bound in `featureBindings`; isolated tests may leave it null to omit
/// project choices when recording a manual cash movement.

final class CashbookProjectsRepositoryProvider
    extends
        $FunctionalProvider<
          ProjectsRepository?,
          ProjectsRepository?,
          ProjectsRepository?
        >
    with $Provider<ProjectsRepository?> {
  /// Projects repository as Cashbook sees it (`F15` composition root).
  /// Bound in `featureBindings`; isolated tests may leave it null to omit
  /// project choices when recording a manual cash movement.
  CashbookProjectsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cashbookProjectsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashbookProjectsRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProjectsRepository?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProjectsRepository? create(Ref ref) {
    return cashbookProjectsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProjectsRepository? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProjectsRepository?>(value),
    );
  }
}

String _$cashbookProjectsRepositoryHash() =>
    r'e51f36afb5cc7d61dfc07222d217c7a7e8416a90';

/// Active and recent projects offered when linking a manual cash entry.

@ProviderFor(cashbookProjectOptions)
final cashbookProjectOptionsProvider = CashbookProjectOptionsProvider._();

/// Active and recent projects offered when linking a manual cash entry.

final class CashbookProjectOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ModuleOption<String>>>,
          List<ModuleOption<String>>,
          FutureOr<List<ModuleOption<String>>>
        >
    with
        $FutureModifier<List<ModuleOption<String>>>,
        $FutureProvider<List<ModuleOption<String>>> {
  /// Active and recent projects offered when linking a manual cash entry.
  CashbookProjectOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'cashbookProjectOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashbookProjectOptionsHash();

  @$internal
  @override
  $FutureProviderElement<List<ModuleOption<String>>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ModuleOption<String>>> create(Ref ref) {
    return cashbookProjectOptions(ref);
  }
}

String _$cashbookProjectOptionsHash() =>
    r'7b075f392f2e459f5fd060b434f40a82c9452a1a';
