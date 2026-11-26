import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';

part 'share_link_model.freezed.dart';
part 'share_link_model.g.dart';

/// Wire form of `ShareDto`.
@freezed
abstract class ShareLinkModel with _$ShareLinkModel {
  const factory ShareLinkModel({
    required String id,
    required String url,
    @UtcDateTimeConverter() required DateTime expiresAtUtc,
    required int downloadCount,
    String? label,
    String? exportId,
    String? attachmentId,
    @NullableUtcDateTimeConverter() DateTime? revokedAtUtc,
  }) = _ShareLinkModel;

  const ShareLinkModel._();

  factory ShareLinkModel.fromJson(Map<String, dynamic> json) =>
      _$ShareLinkModelFromJson(json);

  ShareLink toEntity() => ShareLink(
    id: id,
    url: url,
    expiresAtUtc: expiresAtUtc,
    downloadCount: downloadCount,
    label: label,
    exportId: exportId,
    attachmentId: attachmentId,
    revokedAtUtc: revokedAtUtc,
  );
}

/// Wire form of `ShareRequest`.
@freezed
abstract class ShareRequestModel with _$ShareRequestModel {
  const factory ShareRequestModel({
    String? exportId,
    String? attachmentId,
    int? expiresInHours,
    String? label,
  }) = _ShareRequestModel;

  factory ShareRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ShareRequestModelFromJson(json);

  factory ShareRequestModel.fromEntity(ShareRequest request) =>
      ShareRequestModel(
        exportId: request.exportId,
        attachmentId: request.attachmentId,
        expiresInHours: request.expiresInHours,
        label: request.label,
      );
}
