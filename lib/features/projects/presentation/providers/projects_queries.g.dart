// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'projects_queries.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One page of `GET /projects` for the filters in the URL.

@ProviderFor(projectsList)
final projectsListProvider = ProjectsListFamily._();

/// One page of `GET /projects` for the filters in the URL.

final class ProjectsListProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<Project>>,
          Paged<Project>,
          FutureOr<Paged<Project>>
        >
    with $FutureModifier<Paged<Project>>, $FutureProvider<Paged<Project>> {
  /// One page of `GET /projects` for the filters in the URL.
  ProjectsListProvider._({
    required ProjectsListFamily super.from,
    required ProjectListQuery super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'projectsListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectsListHash();

  @override
  String toString() {
    return r'projectsListProvider'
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
    return projectsList(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectsListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectsListHash() => r'c8973fe96b1d5b98a8f94528f7fedfe83bd12e1a';

/// One page of `GET /projects` for the filters in the URL.

final class ProjectsListFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Paged<Project>>, ProjectListQuery> {
  ProjectsListFamily._()
    : super(
        retry: noAutoRetry,
        name: r'projectsListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of `GET /projects` for the filters in the URL.

  ProjectsListProvider call(ProjectListQuery query) =>
      ProjectsListProvider._(argument: query, from: this);

  @override
  String toString() => r'projectsListProvider';
}

/// Server counts for the Projects metrics (`totalCount` of a one-row page
/// per status). For Site Supervisors and Viewers they count assigned
/// projects only, because the server filters the list.

@ProviderFor(projectStatusCounts)
final projectStatusCountsProvider = ProjectStatusCountsProvider._();

/// Server counts for the Projects metrics (`totalCount` of a one-row page
/// per status). For Site Supervisors and Viewers they count assigned
/// projects only, because the server filters the list.

final class ProjectStatusCountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<ProjectStatusCounts>,
          ProjectStatusCounts,
          FutureOr<ProjectStatusCounts>
        >
    with
        $FutureModifier<ProjectStatusCounts>,
        $FutureProvider<ProjectStatusCounts> {
  /// Server counts for the Projects metrics (`totalCount` of a one-row page
  /// per status). For Site Supervisors and Viewers they count assigned
  /// projects only, because the server filters the list.
  ProjectStatusCountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'projectStatusCountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$projectStatusCountsHash();

  @$internal
  @override
  $FutureProviderElement<ProjectStatusCounts> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ProjectStatusCounts> create(Ref ref) {
    return projectStatusCounts(ref);
  }
}

String _$projectStatusCountsHash() =>
    r'9b6c4de2cbd2547aa7063a2a755a50a73e401a3f';

@ProviderFor(projectDetail)
final projectDetailProvider = ProjectDetailFamily._();

final class ProjectDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<ProjectDetail>,
          ProjectDetail,
          FutureOr<ProjectDetail>
        >
    with $FutureModifier<ProjectDetail>, $FutureProvider<ProjectDetail> {
  ProjectDetailProvider._({
    required ProjectDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'projectDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectDetailHash();

  @override
  String toString() {
    return r'projectDetailProvider'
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
    return projectDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectDetailHash() => r'c82daae004fce60bd8829d4ed6ed48ebbb2c4098';

final class ProjectDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ProjectDetail>, String> {
  ProjectDetailFamily._()
    : super(
        retry: noAutoRetry,
        name: r'projectDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProjectDetailProvider call(String projectId) =>
      ProjectDetailProvider._(argument: projectId, from: this);

  @override
  String toString() => r'projectDetailProvider';
}

@ProviderFor(projectLedger)
final projectLedgerProvider = ProjectLedgerFamily._();

final class ProjectLedgerProvider
    extends
        $FunctionalProvider<
          AsyncValue<ProjectLedger>,
          ProjectLedger,
          FutureOr<ProjectLedger>
        >
    with $FutureModifier<ProjectLedger>, $FutureProvider<ProjectLedger> {
  ProjectLedgerProvider._({
    required ProjectLedgerFamily super.from,
    required ProjectLedgerParams super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'projectLedgerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectLedgerHash();

  @override
  String toString() {
    return r'projectLedgerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ProjectLedger> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ProjectLedger> create(Ref ref) {
    final argument = this.argument as ProjectLedgerParams;
    return projectLedger(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectLedgerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectLedgerHash() => r'28c9cb34dd2d3478931a80b466c31d88637b2c72';

final class ProjectLedgerFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<ProjectLedger>,
          ProjectLedgerParams
        > {
  ProjectLedgerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'projectLedgerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProjectLedgerProvider call(ProjectLedgerParams params) =>
      ProjectLedgerProvider._(argument: params, from: this);

  @override
  String toString() => r'projectLedgerProvider';
}

@ProviderFor(projectQuotations)
final projectQuotationsProvider = ProjectQuotationsFamily._();

final class ProjectQuotationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ProjectQuotation>>,
          List<ProjectQuotation>,
          FutureOr<List<ProjectQuotation>>
        >
    with
        $FutureModifier<List<ProjectQuotation>>,
        $FutureProvider<List<ProjectQuotation>> {
  ProjectQuotationsProvider._({
    required ProjectQuotationsFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'projectQuotationsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectQuotationsHash();

  @override
  String toString() {
    return r'projectQuotationsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ProjectQuotation>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ProjectQuotation>> create(Ref ref) {
    final argument = this.argument as String;
    return projectQuotations(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectQuotationsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectQuotationsHash() => r'51cfdeb82acca57bd07b1502269f778156f83fe1';

final class ProjectQuotationsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ProjectQuotation>>, String> {
  ProjectQuotationsFamily._()
    : super(
        retry: noAutoRetry,
        name: r'projectQuotationsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProjectQuotationsProvider call(String projectId) =>
      ProjectQuotationsProvider._(argument: projectId, from: this);

  @override
  String toString() => r'projectQuotationsProvider';
}

@ProviderFor(projectBills)
final projectBillsProvider = ProjectBillsFamily._();

final class ProjectBillsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<ProjectBill>>,
          Paged<ProjectBill>,
          FutureOr<Paged<ProjectBill>>
        >
    with
        $FutureModifier<Paged<ProjectBill>>,
        $FutureProvider<Paged<ProjectBill>> {
  ProjectBillsProvider._({
    required ProjectBillsFamily super.from,
    required ProjectBillsParams super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'projectBillsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectBillsHash();

  @override
  String toString() {
    return r'projectBillsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Paged<ProjectBill>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Paged<ProjectBill>> create(Ref ref) {
    final argument = this.argument as ProjectBillsParams;
    return projectBills(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectBillsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectBillsHash() => r'74e7a3344856d7cac98565125fd5054c9db727c0';

final class ProjectBillsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Paged<ProjectBill>>,
          ProjectBillsParams
        > {
  ProjectBillsFamily._()
    : super(
        retry: noAutoRetry,
        name: r'projectBillsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProjectBillsProvider call(ProjectBillsParams params) =>
      ProjectBillsProvider._(argument: params, from: this);

  @override
  String toString() => r'projectBillsProvider';
}

@ProviderFor(projectSettlements)
final projectSettlementsProvider = ProjectSettlementsFamily._();

final class ProjectSettlementsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ProjectSettlement>>,
          List<ProjectSettlement>,
          FutureOr<List<ProjectSettlement>>
        >
    with
        $FutureModifier<List<ProjectSettlement>>,
        $FutureProvider<List<ProjectSettlement>> {
  ProjectSettlementsProvider._({
    required ProjectSettlementsFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'projectSettlementsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectSettlementsHash();

  @override
  String toString() {
    return r'projectSettlementsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ProjectSettlement>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ProjectSettlement>> create(Ref ref) {
    final argument = this.argument as String;
    return projectSettlements(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectSettlementsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectSettlementsHash() =>
    r'6474bab530904f52e248d9e3da693cc02e314f63';

final class ProjectSettlementsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ProjectSettlement>>, String> {
  ProjectSettlementsFamily._()
    : super(
        retry: noAutoRetry,
        name: r'projectSettlementsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProjectSettlementsProvider call(String projectId) =>
      ProjectSettlementsProvider._(argument: projectId, from: this);

  @override
  String toString() => r'projectSettlementsProvider';
}

@ProviderFor(settlementPreview)
final settlementPreviewProvider = SettlementPreviewFamily._();

final class SettlementPreviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<ProjectSettlement>,
          ProjectSettlement,
          FutureOr<ProjectSettlement>
        >
    with
        $FutureModifier<ProjectSettlement>,
        $FutureProvider<ProjectSettlement> {
  SettlementPreviewProvider._({
    required SettlementPreviewFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'settlementPreviewProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$settlementPreviewHash();

  @override
  String toString() {
    return r'settlementPreviewProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ProjectSettlement> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ProjectSettlement> create(Ref ref) {
    final argument = this.argument as String;
    return settlementPreview(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SettlementPreviewProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$settlementPreviewHash() => r'096ffec6210ae8000236e201a7e12875c9c1ab4a';

final class SettlementPreviewFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ProjectSettlement>, String> {
  SettlementPreviewFamily._()
    : super(
        retry: noAutoRetry,
        name: r'settlementPreviewProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SettlementPreviewProvider call(String projectId) =>
      SettlementPreviewProvider._(argument: projectId, from: this);

  @override
  String toString() => r'settlementPreviewProvider';
}

@ProviderFor(projectAssignments)
final projectAssignmentsProvider = ProjectAssignmentsFamily._();

final class ProjectAssignmentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ProjectAssignment>>,
          List<ProjectAssignment>,
          FutureOr<List<ProjectAssignment>>
        >
    with
        $FutureModifier<List<ProjectAssignment>>,
        $FutureProvider<List<ProjectAssignment>> {
  ProjectAssignmentsProvider._({
    required ProjectAssignmentsFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'projectAssignmentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectAssignmentsHash();

  @override
  String toString() {
    return r'projectAssignmentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ProjectAssignment>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ProjectAssignment>> create(Ref ref) {
    final argument = this.argument as String;
    return projectAssignments(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectAssignmentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectAssignmentsHash() =>
    r'2cb07b04dac5112b86fa1d4debbcf4ca5c142c0a';

final class ProjectAssignmentsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ProjectAssignment>>, String> {
  ProjectAssignmentsFamily._()
    : super(
        retry: noAutoRetry,
        name: r'projectAssignmentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProjectAssignmentsProvider call(String projectId) =>
      ProjectAssignmentsProvider._(argument: projectId, from: this);

  @override
  String toString() => r'projectAssignmentsProvider';
}

@ProviderFor(businessMembers)
final businessMembersProvider = BusinessMembersProvider._();

final class BusinessMembersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<BusinessMember>>,
          List<BusinessMember>,
          FutureOr<List<BusinessMember>>
        >
    with
        $FutureModifier<List<BusinessMember>>,
        $FutureProvider<List<BusinessMember>> {
  BusinessMembersProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'businessMembersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$businessMembersHash();

  @$internal
  @override
  $FutureProviderElement<List<BusinessMember>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<BusinessMember>> create(Ref ref) {
    return businessMembers(ref);
  }
}

String _$businessMembersHash() => r'85db0304c2a8daa05be83b73f7f81c77e58ba0fa';

/// Clients a new project can belong to: active (not archived) only, since
/// the server rejects archived owners.

@ProviderFor(clientOptions)
final clientOptionsProvider = ClientOptionsProvider._();

/// Clients a new project can belong to: active (not archived) only, since
/// the server rejects archived owners.

final class ClientOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ClientOption>>,
          List<ClientOption>,
          FutureOr<List<ClientOption>>
        >
    with
        $FutureModifier<List<ClientOption>>,
        $FutureProvider<List<ClientOption>> {
  /// Clients a new project can belong to: active (not archived) only, since
  /// the server rejects archived owners.
  ClientOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'clientOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientOptionsHash();

  @$internal
  @override
  $FutureProviderElement<List<ClientOption>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ClientOption>> create(Ref ref) {
    return clientOptions(ref);
  }
}

String _$clientOptionsHash() => r'1d8788156f748b442c3550210f4ff213e4aa5039';

/// The plan files (`GET /projects/{id}/attachments`). Each fetch carries
/// fresh signed links, so the Plans tab re-reads instead of reusing the
/// project detail's copy.

@ProviderFor(projectAttachments)
final projectAttachmentsProvider = ProjectAttachmentsFamily._();

/// The plan files (`GET /projects/{id}/attachments`). Each fetch carries
/// fresh signed links, so the Plans tab re-reads instead of reusing the
/// project detail's copy.

final class ProjectAttachmentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ProjectAttachment>>,
          List<ProjectAttachment>,
          FutureOr<List<ProjectAttachment>>
        >
    with
        $FutureModifier<List<ProjectAttachment>>,
        $FutureProvider<List<ProjectAttachment>> {
  /// The plan files (`GET /projects/{id}/attachments`). Each fetch carries
  /// fresh signed links, so the Plans tab re-reads instead of reusing the
  /// project detail's copy.
  ProjectAttachmentsProvider._({
    required ProjectAttachmentsFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'projectAttachmentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectAttachmentsHash();

  @override
  String toString() {
    return r'projectAttachmentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ProjectAttachment>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ProjectAttachment>> create(Ref ref) {
    final argument = this.argument as String;
    return projectAttachments(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectAttachmentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectAttachmentsHash() =>
    r'77084fd395c04d51e77b14d7f4d7e8bcc513f9ae';

/// The plan files (`GET /projects/{id}/attachments`). Each fetch carries
/// fresh signed links, so the Plans tab re-reads instead of reusing the
/// project detail's copy.

final class ProjectAttachmentsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ProjectAttachment>>, String> {
  ProjectAttachmentsFamily._()
    : super(
        retry: noAutoRetry,
        name: r'projectAttachmentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The plan files (`GET /projects/{id}/attachments`). Each fetch carries
  /// fresh signed links, so the Plans tab re-reads instead of reusing the
  /// project detail's copy.

  ProjectAttachmentsProvider call(String projectId) =>
      ProjectAttachmentsProvider._(argument: projectId, from: this);

  @override
  String toString() => r'projectAttachmentsProvider';
}
