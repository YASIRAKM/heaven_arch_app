import 'package:freezed_annotation/freezed_annotation.dart';

part 'share_link.freezed.dart';

/// A revocable, expiring public link to an export or attachment
/// (`ShareDto`). [url] is relative to the API host.
@freezed
abstract class ShareLink with _$ShareLink {
  const factory ShareLink({
    required String id,
    required String url,
    required DateTime expiresAtUtc,
    required int downloadCount,
    String? label,
    String? exportId,
    String? attachmentId,
    DateTime? revokedAtUtc,
  }) = _ShareLink;
}

/// A request for a share link (`ShareRequest`). Exactly one of [exportId]
/// and [attachmentId]; [expiresInHours] 1 to 168, the server's default 24.
@freezed
abstract class ShareRequest with _$ShareRequest {
  const factory ShareRequest({
    String? exportId,
    String? attachmentId,
    int? expiresInHours,
    String? label,
  }) = _ShareRequest;
}
