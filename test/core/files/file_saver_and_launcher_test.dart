import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/files/downloaded_file.dart';
import 'package:heavens_architecture/core/files/external_link_launcher.dart';
import 'package:heavens_architecture/core/files/file_saver.dart';

final _pdf = DownloadedFile(
  fileName: 'Q-0042.pdf',
  bytes: Uint8List.fromList([37, 80, 68, 70]),
  mimeType: 'application/pdf',
);

void main() {
  group('PlatformFileSaver', () {
    test('passes name, bytes and type to the platform', () async {
      ({String fileName, Uint8List bytes, String mimeType})? sent;
      final saver = PlatformFileSaver(
        save: ({required fileName, required bytes, required mimeType}) async {
          sent = (fileName: fileName, bytes: bytes, mimeType: mimeType);
          return Uri.file('/downloads/Q-0042.pdf');
        },
      );

      final saved = await saver.save(_pdf);

      expect(saved, Uri.file('/downloads/Q-0042.pdf'));
      expect(sent?.fileName, 'Q-0042.pdf');
      expect(sent?.bytes, [37, 80, 68, 70]);
      expect(sent?.mimeType, 'application/pdf');
    });

    test('returns null when the user cancels', () async {
      final saver = PlatformFileSaver(
        save: ({required fileName, required bytes, required mimeType}) async =>
            null,
      );

      expect(await saver.save(_pdf), isNull);
    });

    test('throws FileAccessException when the platform fails', () async {
      final saver = PlatformFileSaver(
        save: ({required fileName, required bytes, required mimeType}) async =>
            throw StateError('disk full'),
      );

      await expectLater(saver.save(_pdf), throwsA(isA<FileAccessException>()));
    });
  });

  group('UrlLauncherLinkLauncher', () {
    final link = Uri.parse('https://api.example.com/shared/abc');

    test('opens the link', () async {
      Uri? opened;
      final launcher = UrlLauncherLinkLauncher(
        launch: (uri) async {
          opened = uri;
          return true;
        },
      );

      await launcher.open(link);

      expect(opened, link);
    });

    test('throws FileAccessException when nothing can open it', () async {
      final launcher = UrlLauncherLinkLauncher(launch: (_) async => false);

      await expectLater(
        launcher.open(link),
        throwsA(isA<FileAccessException>()),
      );
    });

    test('throws FileAccessException when the plugin fails', () async {
      final launcher = UrlLauncherLinkLauncher(
        launch: (_) async => throw StateError('no browser'),
      );

      await expectLater(
        launcher.open(link),
        throwsA(isA<FileAccessException>()),
      );
    });
  });
}
