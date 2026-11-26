import 'package:freezed_annotation/freezed_annotation.dart';

part 'vendor_option.freezed.dart';

/// A vendor to choose on a bill (`VendorDto` id and name only). Local to this
/// feature because the vendors feature's domain does not exist yet.
@freezed
abstract class VendorOption with _$VendorOption {
  const factory VendorOption({
    required String id,
    required String name,
    required bool isArchived,
  }) = _VendorOption;
}
