import 'package:freezed_annotation/freezed_annotation.dart';

/// An optional, inclusive statement period. Both ends are date-only; a null
/// end is open.
@immutable
final class VendorLedgerPeriod {
  const VendorLedgerPeriod({this.from, this.to});

  final DateTime? from;
  final DateTime? to;

  bool get isAllDates => from == null && to == null;

  /// False when [from] is after [to], which the API rejects.
  bool get isValid {
    final from = this.from;
    final to = this.to;
    return from == null || to == null || !from.isAfter(to);
  }

  @override
  bool operator ==(Object other) =>
      other is VendorLedgerPeriod && other.from == from && other.to == to;

  @override
  int get hashCode => Object.hash(from, to);
}
