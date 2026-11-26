// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_list_search.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The quotations list search text. Search narrows rows already loaded, so it
/// is held here rather than in the URL; status and project are in the URL.

@ProviderFor(QuotationListSearch)
final quotationListSearchProvider = QuotationListSearchProvider._();

/// The quotations list search text. Search narrows rows already loaded, so it
/// is held here rather than in the URL; status and project are in the URL.
final class QuotationListSearchProvider
    extends $NotifierProvider<QuotationListSearch, String> {
  /// The quotations list search text. Search narrows rows already loaded, so it
  /// is held here rather than in the URL; status and project are in the URL.
  QuotationListSearchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quotationListSearchProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quotationListSearchHash();

  @$internal
  @override
  QuotationListSearch create() => QuotationListSearch();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$quotationListSearchHash() =>
    r'5b5447af7eed199e8ff1ee1948c90df565f99d6c';

/// The quotations list search text. Search narrows rows already loaded, so it
/// is held here rather than in the URL; status and project are in the URL.

abstract class _$QuotationListSearch extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
