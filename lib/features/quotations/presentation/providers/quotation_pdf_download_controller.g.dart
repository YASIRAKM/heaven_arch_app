// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_pdf_download_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Downloads a quotation version's PDF (`GET /quotations/{id}/pdf`) and
/// saves it.
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), saved
/// (`AsyncData(uri)`; null when cancelled or taken by the browser) or failed
/// (`AsyncError(Failure)`). Read only, so nothing is invalidated.

@ProviderFor(QuotationPdfDownloadController)
final quotationPdfDownloadControllerProvider =
    QuotationPdfDownloadControllerProvider._();

/// Downloads a quotation version's PDF (`GET /quotations/{id}/pdf`) and
/// saves it.
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), saved
/// (`AsyncData(uri)`; null when cancelled or taken by the browser) or failed
/// (`AsyncError(Failure)`). Read only, so nothing is invalidated.
final class QuotationPdfDownloadControllerProvider
    extends
        $NotifierProvider<QuotationPdfDownloadController, AsyncValue<Uri?>> {
  /// Downloads a quotation version's PDF (`GET /quotations/{id}/pdf`) and
  /// saves it.
  ///
  /// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), saved
  /// (`AsyncData(uri)`; null when cancelled or taken by the browser) or failed
  /// (`AsyncError(Failure)`). Read only, so nothing is invalidated.
  QuotationPdfDownloadControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quotationPdfDownloadControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quotationPdfDownloadControllerHash();

  @$internal
  @override
  QuotationPdfDownloadController create() => QuotationPdfDownloadController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Uri?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Uri?>>(value),
    );
  }
}

String _$quotationPdfDownloadControllerHash() =>
    r'c2367fe0df59d3576834ca6643a5941093654242';

/// Downloads a quotation version's PDF (`GET /quotations/{id}/pdf`) and
/// saves it.
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), saved
/// (`AsyncData(uri)`; null when cancelled or taken by the browser) or failed
/// (`AsyncError(Failure)`). Read only, so nothing is invalidated.

abstract class _$QuotationPdfDownloadController
    extends $Notifier<AsyncValue<Uri?>> {
  AsyncValue<Uri?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Uri?>, AsyncValue<Uri?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Uri?>, AsyncValue<Uri?>>,
              AsyncValue<Uri?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
