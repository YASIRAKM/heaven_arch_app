import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/materials/domain/entities/return_line_input.dart';

part 'material_return_input.freezed.dart';

/// `MaterialReturnRequest`: goods returned against a posted bill.
@freezed
abstract class MaterialReturnInput with _$MaterialReturnInput {
  const factory MaterialReturnInput({
    required DateTime returnDate,
    required String? reason,
    required List<ReturnLineInput> lines,
  }) = _MaterialReturnInput;
}
