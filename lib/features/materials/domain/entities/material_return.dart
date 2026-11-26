import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return_line.dart';

part 'material_return.freezed.dart';

/// `MaterialReturnDto`: goods returned after posting.
@freezed
abstract class MaterialReturn with _$MaterialReturn {
  const factory MaterialReturn({
    required String id,
    required DateTime returnDate,
    required Decimal amount,
    required String? reason,
    required List<MaterialReturnLine> lines,
    required DateTime createdAtUtc,
  }) = _MaterialReturn;
}
