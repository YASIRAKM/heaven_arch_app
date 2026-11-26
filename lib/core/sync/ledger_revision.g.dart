// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ledger_revision.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// App-wide "money changed" signal.
///
/// A write in one module (a receipt, an advance, a payroll payment, a cash
/// entry, a bill, a settlement) changes figures that other modules show:
/// project credit and ledger, client roll-ups, the cashbook, vendor
/// statements and reports. Features may not invalidate each other's
/// providers, so instead every read that shows ledger-derived money watches
/// this counter, and every successful money or ledger write calls [bump].
/// Open screens then reload from the server; nothing is computed locally.

@ProviderFor(LedgerRevision)
final ledgerRevisionProvider = LedgerRevisionProvider._();

/// App-wide "money changed" signal.
///
/// A write in one module (a receipt, an advance, a payroll payment, a cash
/// entry, a bill, a settlement) changes figures that other modules show:
/// project credit and ledger, client roll-ups, the cashbook, vendor
/// statements and reports. Features may not invalidate each other's
/// providers, so instead every read that shows ledger-derived money watches
/// this counter, and every successful money or ledger write calls [bump].
/// Open screens then reload from the server; nothing is computed locally.
final class LedgerRevisionProvider
    extends $NotifierProvider<LedgerRevision, int> {
  /// App-wide "money changed" signal.
  ///
  /// A write in one module (a receipt, an advance, a payroll payment, a cash
  /// entry, a bill, a settlement) changes figures that other modules show:
  /// project credit and ledger, client roll-ups, the cashbook, vendor
  /// statements and reports. Features may not invalidate each other's
  /// providers, so instead every read that shows ledger-derived money watches
  /// this counter, and every successful money or ledger write calls [bump].
  /// Open screens then reload from the server; nothing is computed locally.
  LedgerRevisionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ledgerRevisionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ledgerRevisionHash();

  @$internal
  @override
  LedgerRevision create() => LedgerRevision();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$ledgerRevisionHash() => r'b724fbfb1cee61f4060b1a13d3607d546a7e3ddf';

/// App-wide "money changed" signal.
///
/// A write in one module (a receipt, an advance, a payroll payment, a cash
/// entry, a bill, a settlement) changes figures that other modules show:
/// project credit and ledger, client roll-ups, the cashbook, vendor
/// statements and reports. Features may not invalidate each other's
/// providers, so instead every read that shows ledger-derived money watches
/// this counter, and every successful money or ledger write calls [bump].
/// Open screens then reload from the server; nothing is computed locally.

abstract class _$LedgerRevision extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
