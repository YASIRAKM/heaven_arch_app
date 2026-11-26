// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bills_list_query_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds search and page for one status scope (`all`, `draft`, ...). Search
/// is debounced so typing does not send a request per keystroke.

@ProviderFor(BillsListQueryController)
final billsListQueryControllerProvider = BillsListQueryControllerFamily._();

/// Holds search and page for one status scope (`all`, `draft`, ...). Search
/// is debounced so typing does not send a request per keystroke.
final class BillsListQueryControllerProvider
    extends $NotifierProvider<BillsListQueryController, BillsListQuery> {
  /// Holds search and page for one status scope (`all`, `draft`, ...). Search
  /// is debounced so typing does not send a request per keystroke.
  BillsListQueryControllerProvider._({
    required BillsListQueryControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'billsListQueryControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$billsListQueryControllerHash();

  @override
  String toString() {
    return r'billsListQueryControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  BillsListQueryController create() => BillsListQueryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BillsListQuery value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BillsListQuery>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is BillsListQueryControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$billsListQueryControllerHash() =>
    r'803e22b5d4a7b11a7725c3de22053a2505c9ae40';

/// Holds search and page for one status scope (`all`, `draft`, ...). Search
/// is debounced so typing does not send a request per keystroke.

final class BillsListQueryControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          BillsListQueryController,
          BillsListQuery,
          BillsListQuery,
          BillsListQuery,
          String
        > {
  BillsListQueryControllerFamily._()
    : super(
        retry: null,
        name: r'billsListQueryControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Holds search and page for one status scope (`all`, `draft`, ...). Search
  /// is debounced so typing does not send a request per keystroke.

  BillsListQueryControllerProvider call(String scope) =>
      BillsListQueryControllerProvider._(argument: scope, from: this);

  @override
  String toString() => r'billsListQueryControllerProvider';
}

/// Holds search and page for one status scope (`all`, `draft`, ...). Search
/// is debounced so typing does not send a request per keystroke.

abstract class _$BillsListQueryController extends $Notifier<BillsListQuery> {
  late final _$args = ref.$arg as String;
  String get scope => _$args;

  BillsListQuery build(String scope);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<BillsListQuery, BillsListQuery>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BillsListQuery, BillsListQuery>,
              BillsListQuery,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
