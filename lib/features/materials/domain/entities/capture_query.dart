import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_mode.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';

part 'capture_query.freezed.dart';

/// `CaptureListQuery`. The API has no search for captures.
@freezed
abstract class CaptureQuery with _$CaptureQuery {
  const factory CaptureQuery({
    @Default(1) int page,
    @Default(25) int pageSize,
    CaptureState? state,
    CaptureMode? mode,
    String? projectId,
  }) = _CaptureQuery;
}
