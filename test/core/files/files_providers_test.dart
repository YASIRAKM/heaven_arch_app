import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/files/downloaded_file.dart';
import 'package:heavens_architecture/core/files/external_link_launcher.dart';
import 'package:heavens_architecture/core/files/file_downloader.dart';
import 'package:heavens_architecture/core/files/file_picker_service.dart';
import 'package:heavens_architecture/core/files/file_saver.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/file_fakes.dart';
import '../../helpers/mocks.dart';

void main() {
  test('exposes the platform implementations behind the interfaces', () {
    final container = ProviderContainer.test(
      overrides: [apiClientProvider.overrideWithValue(MockApiClient())],
    );

    expect(
      container.read(filePickerServiceProvider),
      isA<PlatformFilePickerService>(),
    );
    expect(container.read(fileSaverProvider), isA<PlatformFileSaver>());
    expect(
      container.read(externalLinkLauncherProvider),
      isA<UrlLauncherLinkLauncher>(),
    );
    expect(container.read(fileDownloaderProvider), isA<ApiFileDownloader>());
  });

  test('the downloader uses the overridden ApiClient and FileSaver', () async {
    final api = MockApiClient();
    final saver = FakeFileSaver(result: Uri.parse('blob:quote.pdf'));
    final pdf = DownloadedFile(
      fileName: 'Quotation-Q-3.pdf',
      bytes: Uint8List.fromList([37, 80, 68, 70]),
      mimeType: 'application/pdf',
    );
    when(
      () => api.getBytes('quotations/q-3/pdf', fallbackFileName: 'quote.pdf'),
    ).thenAnswer((_) async => pdf);
    final container = ProviderContainer.test(
      overrides: [
        apiClientProvider.overrideWithValue(api),
        fileSaverProvider.overrideWithValue(saver),
      ],
    );

    final result = await container
        .read(fileDownloaderProvider)
        .downloadAndSave('quotations/q-3/pdf', fallbackFileName: 'quote.pdf');

    expect(result.getRight().toNullable(), Uri.parse('blob:quote.pdf'));
    expect(saver.saved, [pdf]);
  });
}
