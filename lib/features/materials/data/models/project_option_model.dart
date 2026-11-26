import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';

part 'project_option_model.freezed.dart';
part 'project_option_model.g.dart';

/// The `ProjectDto` fields a bill needs; the rest of the record is ignored.
@freezed
abstract class ProjectOptionModel with _$ProjectOptionModel {
  const factory ProjectOptionModel({
    required String id,
    required String name,
    required String clientName,
  }) = _ProjectOptionModel;

  const ProjectOptionModel._();

  factory ProjectOptionModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectOptionModelFromJson(json);

  ProjectOption toEntity() =>
      ProjectOption(id: id, name: name, clientName: clientName);
}
