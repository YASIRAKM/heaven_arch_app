// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_log_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One page of the audit log for the filters in the URL (`GET /audit`).
///
/// The filters are the family argument because the URL owns them; a filter
/// change is a navigation, which builds a new page of results.

@ProviderFor(AuditLogController)
final auditLogControllerProvider = AuditLogControllerFamily._();

/// One page of the audit log for the filters in the URL (`GET /audit`).
///
/// The filters are the family argument because the URL owns them; a filter
/// change is a navigation, which builds a new page of results.
final class AuditLogControllerProvider
    extends $AsyncNotifierProvider<AuditLogController, Paged<AuditEvent>> {
  /// One page of the audit log for the filters in the URL (`GET /audit`).
  ///
  /// The filters are the family argument because the URL owns them; a filter
  /// change is a navigation, which builds a new page of results.
  AuditLogControllerProvider._({
    required AuditLogControllerFamily super.from,
    required AuditFilter super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'auditLogControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$auditLogControllerHash();

  @override
  String toString() {
    return r'auditLogControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AuditLogController create() => AuditLogController();

  @override
  bool operator ==(Object other) {
    return other is AuditLogControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$auditLogControllerHash() =>
    r'ab19b28502949cd6901b0cde68f494c0694f4100';

/// One page of the audit log for the filters in the URL (`GET /audit`).
///
/// The filters are the family argument because the URL owns them; a filter
/// change is a navigation, which builds a new page of results.

final class AuditLogControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AuditLogController,
          AsyncValue<Paged<AuditEvent>>,
          Paged<AuditEvent>,
          FutureOr<Paged<AuditEvent>>,
          AuditFilter
        > {
  AuditLogControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'auditLogControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of the audit log for the filters in the URL (`GET /audit`).
  ///
  /// The filters are the family argument because the URL owns them; a filter
  /// change is a navigation, which builds a new page of results.

  AuditLogControllerProvider call(AuditFilter filter) =>
      AuditLogControllerProvider._(argument: filter, from: this);

  @override
  String toString() => r'auditLogControllerProvider';
}

/// One page of the audit log for the filters in the URL (`GET /audit`).
///
/// The filters are the family argument because the URL owns them; a filter
/// change is a navigation, which builds a new page of results.

abstract class _$AuditLogController extends $AsyncNotifier<Paged<AuditEvent>> {
  late final _$args = ref.$arg as AuditFilter;
  AuditFilter get filter => _$args;

  FutureOr<Paged<AuditEvent>> build(AuditFilter filter);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<Paged<AuditEvent>>, Paged<AuditEvent>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Paged<AuditEvent>>, Paged<AuditEvent>>,
              AsyncValue<Paged<AuditEvent>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
