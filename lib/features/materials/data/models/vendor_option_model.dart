import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';

part 'vendor_option_model.freezed.dart';
part 'vendor_option_model.g.dart';

/// The `VendorDto` fields a bill needs; the rest of the record is ignored.
@freezed
abstract class VendorOptionModel with _$VendorOptionModel {
  const factory VendorOptionModel({
    required String id,
    required String name,
    @Default(false) bool isArchived,
  }) = _VendorOptionModel;

  const VendorOptionModel._();

  factory VendorOptionModel.fromJson(Map<String, dynamic> json) =>
      _$VendorOptionModelFromJson(json);

  VendorOption toEntity() =>
      VendorOption(id: id, name: name, isArchived: isArchived);
}
