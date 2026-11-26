import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_option.freezed.dart';

/// A project to choose on a bill (`ProjectDto` id, name and client). Local to
/// this feature so it does not depend on the projects feature's progress.
@freezed
abstract class ProjectOption with _$ProjectOption {
  const factory ProjectOption({
    required String id,
    required String name,
    required String clientName,
  }) = _ProjectOption;
}
