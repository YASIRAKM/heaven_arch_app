// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_queries.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(projectQuotations)
final projectQuotationsProvider = ProjectQuotationsFamily._();

final class ProjectQuotationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<QuotationSummary>>,
          List<QuotationSummary>,
          FutureOr<List<QuotationSummary>>
        >
    with
        $FutureModifier<List<QuotationSummary>>,
        $FutureProvider<List<QuotationSummary>> {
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
  $FutureProviderElement<List<QuotationSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<QuotationSummary>> create(Ref ref) {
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

String _$projectQuotationsHash() => r'cccb5e039fc747851b5acd73ae3cecb02b206bfa';

final class ProjectQuotationsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<QuotationSummary>>, String> {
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

@ProviderFor(quotationDetail)
final quotationDetailProvider = QuotationDetailFamily._();

final class QuotationDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<Quotation>,
          Quotation,
          FutureOr<Quotation>
        >
    with $FutureModifier<Quotation>, $FutureProvider<Quotation> {
  QuotationDetailProvider._({
    required QuotationDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'quotationDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$quotationDetailHash();

  @override
  String toString() {
    return r'quotationDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Quotation> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Quotation> create(Ref ref) {
    final argument = this.argument as String;
    return quotationDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is QuotationDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$quotationDetailHash() => r'dfbe72a64340aae26fce2c037734e78d674cc3bf';

final class QuotationDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Quotation>, String> {
  QuotationDetailFamily._()
    : super(
        retry: noAutoRetry,
        name: r'quotationDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  QuotationDetailProvider call(String quotationId) =>
      QuotationDetailProvider._(argument: quotationId, from: this);

  @override
  String toString() => r'quotationDetailProvider';
}

@ProviderFor(quotationTemplates)
final quotationTemplatesProvider = QuotationTemplatesProvider._();

final class QuotationTemplatesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<QuotationTemplate>>,
          List<QuotationTemplate>,
          FutureOr<List<QuotationTemplate>>
        >
    with
        $FutureModifier<List<QuotationTemplate>>,
        $FutureProvider<List<QuotationTemplate>> {
  QuotationTemplatesProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'quotationTemplatesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quotationTemplatesHash();

  @$internal
  @override
  $FutureProviderElement<List<QuotationTemplate>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<QuotationTemplate>> create(Ref ref) {
    return quotationTemplates(ref);
  }
}

String _$quotationTemplatesHash() =>
    r'0baa31436d53028ca1f4597c7b7e022dacc078fd';

@ProviderFor(quotationProjectOptions)
final quotationProjectOptionsProvider = QuotationProjectOptionsProvider._();

final class QuotationProjectOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<QuotationProject>>,
          Paged<QuotationProject>,
          FutureOr<Paged<QuotationProject>>
        >
    with
        $FutureModifier<Paged<QuotationProject>>,
        $FutureProvider<Paged<QuotationProject>> {
  QuotationProjectOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'quotationProjectOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quotationProjectOptionsHash();

  @$internal
  @override
  $FutureProviderElement<Paged<QuotationProject>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Paged<QuotationProject>> create(Ref ref) {
    return quotationProjectOptions(ref);
  }
}

String _$quotationProjectOptionsHash() =>
    r'ca13c86874cbc7b33187d21f0af8386bbeb98458';

/// The project a quotation belongs to, for its closed state. A closed
/// project refuses create, edit, approve and revise.

@ProviderFor(quotationProject)
final quotationProjectProvider = QuotationProjectFamily._();

/// The project a quotation belongs to, for its closed state. A closed
/// project refuses create, edit, approve and revise.

final class QuotationProjectProvider
    extends
        $FunctionalProvider<
          AsyncValue<QuotationProject>,
          QuotationProject,
          FutureOr<QuotationProject>
        >
    with $FutureModifier<QuotationProject>, $FutureProvider<QuotationProject> {
  /// The project a quotation belongs to, for its closed state. A closed
  /// project refuses create, edit, approve and revise.
  QuotationProjectProvider._({
    required QuotationProjectFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'quotationProjectProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$quotationProjectHash();

  @override
  String toString() {
    return r'quotationProjectProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<QuotationProject> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<QuotationProject> create(Ref ref) {
    final argument = this.argument as String;
    return quotationProject(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is QuotationProjectProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$quotationProjectHash() => r'dfad02df911a3ac135462f4d4dfab5520e6ac624';

/// The project a quotation belongs to, for its closed state. A closed
/// project refuses create, edit, approve and revise.

final class QuotationProjectFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<QuotationProject>, String> {
  QuotationProjectFamily._()
    : super(
        retry: noAutoRetry,
        name: r'quotationProjectProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The project a quotation belongs to, for its closed state. A closed
  /// project refuses create, edit, approve and revise.

  QuotationProjectProvider call(String projectId) =>
      QuotationProjectProvider._(argument: projectId, from: this);

  @override
  String toString() => r'quotationProjectProvider';
}
