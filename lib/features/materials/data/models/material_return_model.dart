import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/materials/data/models/material_return_line_model.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return.dart';

part 'material_return_model.freezed.dart';
part 'material_return_model.g.dart';

/// `MaterialReturnDto` on the wire.
@freezed
abstract class MaterialReturnModel with _$MaterialReturnModel {
  const factory MaterialReturnModel({
    required String id,
    @DateOnlyConverter() required DateTime returnDate,
    @DecimalConverter() required Decimal amount,
    required String? reason,
    required List<MaterialReturnLineModel> lines,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
  }) = _MaterialReturnModel;

  const MaterialReturnModel._();

  factory MaterialReturnModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialReturnModelFromJson(json);

  MaterialReturn toEntity() => MaterialReturn(
    id: id,
    returnDate: returnDate,
    amount: amount,
    reason: reason,
    lines: [for (final line in lines) line.toEntity()],
    createdAtUtc: createdAtUtc,
  );
}
