// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_action_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Creates an export (`POST /exports`) and reports progress as state.
///
/// The idempotency key comes from the export dialog, which keeps one per
/// intent and reuses it on retry. Success is set only after the server
/// answers; a job the server reports as failed is still a server answer and
/// is shown with its error text.

@ProviderFor(ExportActionController)
final exportActionControllerProvider = ExportActionControllerProvider._();

/// Creates an export (`POST /exports`) and reports progress as state.
///
/// The idempotency key comes from the export dialog, which keeps one per
/// intent and reuses it on retry. Success is set only after the server
/// answers; a job the server reports as failed is still a server answer and
/// is shown with its error text.
final class ExportActionControllerProvider
    extends
        $NotifierProvider<ExportActionController, ReportMutation<ExportJob>> {
  /// Creates an export (`POST /exports`) and reports progress as state.
  ///
  /// The idempotency key comes from the export dialog, which keeps one per
  /// intent and reuses it on retry. Success is set only after the server
  /// answers; a job the server reports as failed is still a server answer and
  /// is shown with its error text.
  ExportActionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exportActionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exportActionControllerHash();

  @$internal
  @override
  ExportActionController create() => ExportActionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReportMutation<ExportJob> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReportMutation<ExportJob>>(value),
    );
  }
}

String _$exportActionControllerHash() =>
    r'00634242ea777ad8e40bd1aae9885a620bf08eac';

/// Creates an export (`POST /exports`) and reports progress as state.
///
/// The idempotency key comes from the export dialog, which keeps one per
/// intent and reuses it on retry. Success is set only after the server
/// answers; a job the server reports as failed is still a server answer and
/// is shown with its error text.

abstract class _$ExportActionController
    extends $Notifier<ReportMutation<ExportJob>> {
  ReportMutation<ExportJob> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<ReportMutation<ExportJob>, ReportMutation<ExportJob>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReportMutation<ExportJob>, ReportMutation<ExportJob>>,
              ReportMutation<ExportJob>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Fetches a fresh signed download link for an existing export
/// (`GET /exports/{id}`), because links expire after 30 minutes.

@ProviderFor(ExportLinkController)
final exportLinkControllerProvider = ExportLinkControllerProvider._();

/// Fetches a fresh signed download link for an existing export
/// (`GET /exports/{id}`), because links expire after 30 minutes.
final class ExportLinkControllerProvider
    extends $NotifierProvider<ExportLinkController, ReportMutation<ExportJob>> {
  /// Fetches a fresh signed download link for an existing export
  /// (`GET /exports/{id}`), because links expire after 30 minutes.
  ExportLinkControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exportLinkControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exportLinkControllerHash();

  @$internal
  @override
  ExportLinkController create() => ExportLinkController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReportMutation<ExportJob> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReportMutation<ExportJob>>(value),
    );
  }
}

String _$exportLinkControllerHash() =>
    r'de9662320bdfcc1fc5a688a1bb25773c03163eb5';

/// Fetches a fresh signed download link for an existing export
/// (`GET /exports/{id}`), because links expire after 30 minutes.

abstract class _$ExportLinkController
    extends $Notifier<ReportMutation<ExportJob>> {
  ReportMutation<ExportJob> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<ReportMutation<ExportJob>, ReportMutation<ExportJob>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReportMutation<ExportJob>, ReportMutation<ExportJob>>,
              ReportMutation<ExportJob>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
