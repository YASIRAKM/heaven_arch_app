// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_queries.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One page of projects to settle (`GET /projects`).

@ProviderFor(settlementProjects)
final settlementProjectsProvider = SettlementProjectsFamily._();

/// One page of projects to settle (`GET /projects`).

final class SettlementProjectsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<Project>>,
          Paged<Project>,
          FutureOr<Paged<Project>>
        >
    with $FutureModifier<Paged<Project>>, $FutureProvider<Paged<Project>> {
  /// One page of projects to settle (`GET /projects`).
  SettlementProjectsProvider._({
    required SettlementProjectsFamily super.from,
    required ProjectListQuery super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'settlementProjectsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$settlementProjectsHash();

  @override
  String toString() {
    return r'settlementProjectsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Paged<Project>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Paged<Project>> create(Ref ref) {
    final argument = this.argument as ProjectListQuery;
    return settlementProjects(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SettlementProjectsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$settlementProjectsHash() =>
    r'0beff5f1191e989a57a0d4ffa563e9378afcd0b8';

/// One page of projects to settle (`GET /projects`).

final class SettlementProjectsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Paged<Project>>, ProjectListQuery> {
  SettlementProjectsFamily._()
    : super(
        retry: noAutoRetry,
        name: r'settlementProjectsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of projects to settle (`GET /projects`).

  SettlementProjectsProvider call(ProjectListQuery query) =>
      SettlementProjectsProvider._(argument: query, from: this);

  @override
  String toString() => r'settlementProjectsProvider';
}

/// The project a settlement belongs to (`GET /projects/{id}`).

@ProviderFor(settlementProject)
final settlementProjectProvider = SettlementProjectFamily._();

/// The project a settlement belongs to (`GET /projects/{id}`).

final class SettlementProjectProvider
    extends
        $FunctionalProvider<
          AsyncValue<ProjectDetail>,
          ProjectDetail,
          FutureOr<ProjectDetail>
        >
    with $FutureModifier<ProjectDetail>, $FutureProvider<ProjectDetail> {
  /// The project a settlement belongs to (`GET /projects/{id}`).
  SettlementProjectProvider._({
    required SettlementProjectFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'settlementProjectProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$settlementProjectHash();

  @override
  String toString() {
    return r'settlementProjectProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ProjectDetail> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ProjectDetail> create(Ref ref) {
    final argument = this.argument as String;
    return settlementProject(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SettlementProjectProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$settlementProjectHash() => r'6d212d4a7c2b8919018ca6341bbce15cc9f027ff';

/// The project a settlement belongs to (`GET /projects/{id}`).

final class SettlementProjectFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ProjectDetail>, String> {
  SettlementProjectFamily._()
    : super(
        retry: noAutoRetry,
        name: r'settlementProjectProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The project a settlement belongs to (`GET /projects/{id}`).

  SettlementProjectProvider call(String projectId) =>
      SettlementProjectProvider._(argument: projectId, from: this);

  @override
  String toString() => r'settlementProjectProvider';
}

/// The live reconciliation (`GET /projects/{id}/settlement-preview`).

@ProviderFor(projectSettlementPreview)
final projectSettlementPreviewProvider = ProjectSettlementPreviewFamily._();

/// The live reconciliation (`GET /projects/{id}/settlement-preview`).

final class ProjectSettlementPreviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<Settlement>,
          Settlement,
          FutureOr<Settlement>
        >
    with $FutureModifier<Settlement>, $FutureProvider<Settlement> {
  /// The live reconciliation (`GET /projects/{id}/settlement-preview`).
  ProjectSettlementPreviewProvider._({
    required ProjectSettlementPreviewFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'projectSettlementPreviewProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectSettlementPreviewHash();

  @override
  String toString() {
    return r'projectSettlementPreviewProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Settlement> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Settlement> create(Ref ref) {
    final argument = this.argument as String;
    return projectSettlementPreview(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectSettlementPreviewProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectSettlementPreviewHash() =>
    r'2a19bc80b1351892e3ff3b0a4fe418829b0ef7ec';

/// The live reconciliation (`GET /projects/{id}/settlement-preview`).

final class ProjectSettlementPreviewFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Settlement>, String> {
  ProjectSettlementPreviewFamily._()
    : super(
        retry: noAutoRetry,
        name: r'projectSettlementPreviewProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The live reconciliation (`GET /projects/{id}/settlement-preview`).

  ProjectSettlementPreviewProvider call(String projectId) =>
      ProjectSettlementPreviewProvider._(argument: projectId, from: this);

  @override
  String toString() => r'projectSettlementPreviewProvider';
}

/// Saved snapshots of a project (`GET /projects/{id}/settlements`).

@ProviderFor(projectSettlementHistory)
final projectSettlementHistoryProvider = ProjectSettlementHistoryFamily._();

/// Saved snapshots of a project (`GET /projects/{id}/settlements`).

final class ProjectSettlementHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Settlement>>,
          List<Settlement>,
          FutureOr<List<Settlement>>
        >
    with $FutureModifier<List<Settlement>>, $FutureProvider<List<Settlement>> {
  /// Saved snapshots of a project (`GET /projects/{id}/settlements`).
  ProjectSettlementHistoryProvider._({
    required ProjectSettlementHistoryFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'projectSettlementHistoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectSettlementHistoryHash();

  @override
  String toString() {
    return r'projectSettlementHistoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Settlement>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Settlement>> create(Ref ref) {
    final argument = this.argument as String;
    return projectSettlementHistory(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectSettlementHistoryProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectSettlementHistoryHash() =>
    r'518196d36530968ffedcff560c55c75547a20397';

/// Saved snapshots of a project (`GET /projects/{id}/settlements`).

final class ProjectSettlementHistoryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Settlement>>, String> {
  ProjectSettlementHistoryFamily._()
    : super(
        retry: noAutoRetry,
        name: r'projectSettlementHistoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Saved snapshots of a project (`GET /projects/{id}/settlements`).

  ProjectSettlementHistoryProvider call(String projectId) =>
      ProjectSettlementHistoryProvider._(argument: projectId, from: this);

  @override
  String toString() => r'projectSettlementHistoryProvider';
}

/// One saved settlement (`GET /settlements/{id}`).

@ProviderFor(settlementDetail)
final settlementDetailProvider = SettlementDetailFamily._();

/// One saved settlement (`GET /settlements/{id}`).

final class SettlementDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<Settlement>,
          Settlement,
          FutureOr<Settlement>
        >
    with $FutureModifier<Settlement>, $FutureProvider<Settlement> {
  /// One saved settlement (`GET /settlements/{id}`).
  SettlementDetailProvider._({
    required SettlementDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'settlementDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$settlementDetailHash();

  @override
  String toString() {
    return r'settlementDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Settlement> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Settlement> create(Ref ref) {
    final argument = this.argument as String;
    return settlementDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SettlementDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$settlementDetailHash() => r'db9700caeff886495894f7a928de018a897f0c7f';

/// One saved settlement (`GET /settlements/{id}`).

final class SettlementDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Settlement>, String> {
  SettlementDetailFamily._()
    : super(
        retry: noAutoRetry,
        name: r'settlementDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One saved settlement (`GET /settlements/{id}`).

  SettlementDetailProvider call(String settlementId) =>
      SettlementDetailProvider._(argument: settlementId, from: this);

  @override
  String toString() => r'settlementDetailProvider';
}
