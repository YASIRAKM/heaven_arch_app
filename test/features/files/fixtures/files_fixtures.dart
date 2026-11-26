import 'dart:typed_data';

import 'package:heavens_architecture/core/files/downloaded_file.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/files/domain/entities/file_info.dart';

const fileId = '9807076a-b67b-4b2c-907e-9c6e780f5c5f';

/// `GET /api/v1/files/{fileId}/info` in `api-examples.json` (the token is
/// redacted there as `…`).
Json fileInfoJson() => {
  'id': fileId,
  'originalFileName': 'plan.pdf',
  'contentType': 'application/pdf',
  'sizeBytes': 202,
  'pageCount': 1,
  'ownerType': 'ProjectAttachment',
  'ownerId': '70b27364-8028-4379-9020-30ca5a48c4ce',
  'url': '/api/v1/files/$fileId?token=abc%2Bdef',
  'createdAtUtc': '2026-10-26T18:27:47.48361Z',
};

final planInfo = FileInfo(
  id: fileId,
  originalFileName: 'plan.pdf',
  contentType: 'application/pdf',
  sizeBytes: 202,
  pageCount: 1,
  ownerType: 'ProjectAttachment',
  ownerId: '70b27364-8028-4379-9020-30ca5a48c4ce',
  createdAtUtc: DateTime.parse('2026-10-26T18:27:47.48361Z'),
);

final planPdf = DownloadedFile(
  fileName: 'plan.pdf',
  bytes: Uint8List.fromList([0x25, 0x50, 0x44, 0x46]),
  mimeType: 'application/pdf',
);
