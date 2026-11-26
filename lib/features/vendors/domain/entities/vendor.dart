import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'vendor.freezed.dart';

/// A supplier, with the payable the server computes from its ledger.
@freezed
abstract class Vendor with _$Vendor {
  const factory Vendor({
    required String id,
    required String name,
    required Decimal openingBalance,
    required bool isArchived,

    /// Credits minus debits on the vendor ledger, as the server sends it.
    required Decimal remainingPayable,
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    String? contactPerson,
    String? phone,
    String? email,
    String? category,
    String? address,
    String? gstin,

    /// Date-only (`DateTime.utc(y, m, d)`).
    DateTime? openingBalanceDate,
    String? notes,
  }) = _Vendor;
}
