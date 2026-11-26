import 'package:freezed_annotation/freezed_annotation.dart';

part 'fleet_lookup_option.freezed.dart';

/// A record to pick in a form (project, cash account), by id and name.
///
/// Defined here because the projects and cashbook features have no domain
/// yet; replace with theirs once they exist.
@freezed
abstract class FleetLookupOption with _$FleetLookupOption {
  const factory FleetLookupOption({
    required String id,
    required String name,
    String? detail,
  }) = _FleetLookupOption;
}
