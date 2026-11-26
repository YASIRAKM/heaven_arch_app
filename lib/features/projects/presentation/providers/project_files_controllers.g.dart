// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_files_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uploads plan files to a project. Success holds the attachments created.
/// When the outcome is unknown ([isPlanUploadOutcomeUnknown]) the plan list
/// is re-read too, so the user can see whether the files arrived.

@ProviderFor(AddProjectAttachmentsController)
final addProjectAttachmentsControllerProvider =
    AddProjectAttachmentsControllerProvider._();

/// Uploads plan files to a project. Success holds the attachments created.
/// When the outcome is unknown ([isPlanUploadOutcomeUnknown]) the plan list
/// is re-read too, so the user can see whether the files arrived.
final class AddProjectAttachmentsControllerProvider
    extends
        $NotifierProvider<
          AddProjectAttachmentsController,
          AsyncValue<List<ProjectAttachment>?>
        > {
  /// Uploads plan files to a project. Success holds the attachments created.
  /// When the outcome is unknown ([isPlanUploadOutcomeUnknown]) the plan list
  /// is re-read too, so the user can see whether the files arrived.
  AddProjectAttachmentsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addProjectAttachmentsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addProjectAttachmentsControllerHash();

  @$internal
  @override
  AddProjectAttachmentsController create() => AddProjectAttachmentsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<ProjectAttachment>?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<AsyncValue<List<ProjectAttachment>?>>(value),
    );
  }
}

String _$addProjectAttachmentsControllerHash() =>
    r'3ad6e648a9b90ff9e7c9636ea4523a139a2b6bd0';

/// Uploads plan files to a project. Success holds the attachments created.
/// When the outcome is unknown ([isPlanUploadOutcomeUnknown]) the plan list
/// is re-read too, so the user can see whether the files arrived.

abstract class _$AddProjectAttachmentsController
    extends $Notifier<AsyncValue<List<ProjectAttachment>?>> {
  AsyncValue<List<ProjectAttachment>?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<ProjectAttachment>?>,
              AsyncValue<List<ProjectAttachment>?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<ProjectAttachment>?>,
                AsyncValue<List<ProjectAttachment>?>
              >,
              AsyncValue<List<ProjectAttachment>?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Asks the server for a project statement file. Success holds the export
/// job, which may itself report `failed` with the server's reason.

@ProviderFor(ProjectStatementExportController)
final projectStatementExportControllerProvider =
    ProjectStatementExportControllerProvider._();

/// Asks the server for a project statement file. Success holds the export
/// job, which may itself report `failed` with the server's reason.
final class ProjectStatementExportControllerProvider
    extends
        $NotifierProvider<
          ProjectStatementExportController,
          AsyncValue<ProjectStatementExport?>
        > {
  /// Asks the server for a project statement file. Success holds the export
  /// job, which may itself report `failed` with the server's reason.
  ProjectStatementExportControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'projectStatementExportControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$projectStatementExportControllerHash();

  @$internal
  @override
  ProjectStatementExportController create() =>
      ProjectStatementExportController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<ProjectStatementExport?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<ProjectStatementExport?>>(
        value,
      ),
    );
  }
}

String _$projectStatementExportControllerHash() =>
    r'3cf89f0971269576b67dbce06cd5c9fe0a1176e7';

/// Asks the server for a project statement file. Success holds the export
/// job, which may itself report `failed` with the server's reason.

abstract class _$ProjectStatementExportController
    extends $Notifier<AsyncValue<ProjectStatementExport?>> {
  AsyncValue<ProjectStatementExport?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<ProjectStatementExport?>,
              AsyncValue<ProjectStatementExport?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<ProjectStatementExport?>,
                AsyncValue<ProjectStatementExport?>
              >,
              AsyncValue<ProjectStatementExport?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
