import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment_lookup_option.freezed.dart';

/// A record to pick in a form (project, vehicle, vendor, cash account).
///
/// Defined here because the projects, vendors and cashbook features have no
/// domain yet; replace with theirs once they exist.
@freezed
abstract class EquipmentLookupOption with _$EquipmentLookupOption {
  const factory EquipmentLookupOption({
    required String id,
    required String name,
    String? detail,
  }) = _EquipmentLookupOption;
}
