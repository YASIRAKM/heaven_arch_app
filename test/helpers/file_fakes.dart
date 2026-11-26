import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/downloaded_file.dart';
import 'package:heavens_architecture/core/files/external_link_launcher.dart';
import 'package:heavens_architecture/core/files/file_downloader.dart';
import 'package:heavens_architecture/core/files/file_picker_service.dart';
import 'package:heavens_architecture/core/files/file_saver.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';

/// Returns [files] for every pick and records the requests. Override
/// `filePickerServiceProvider` with it in widget and controller tests.
final class FakeFilePickerService implements FilePickerService {
  FakeFilePickerService([this.files = const []]);

  List<UploadFile> files;
  final requests = <({PickableFileKind kind, bool allowMultiple})>[];

  @override
  Future<List<UploadFile>> pickFiles({
    PickableFileKind kind = PickableFileKind.any,
    bool allowMultiple = false,
    String fieldName = UploadFile.defaultFieldName,
  }) async {
    requests.add((kind: kind, allowMultiple: allowMultiple));
    return allowMultiple ? files : files.take(1).toList();
  }
}

/// Records saved files and answers with [result] (null = cancelled).
final class FakeFileSaver implements FileSaver {
  FakeFileSaver({this.result});

  Uri? result;
  final saved = <DownloadedFile>[];

  @override
  Future<Uri?> save(DownloadedFile file) async {
    saved.add(file);
    return result;
  }
}

/// Records opened links.
final class FakeExternalLinkLauncher implements ExternalLinkLauncher {
  final opened = <Uri>[];

  @override
  Future<void> open(Uri uri) async => opened.add(uri);
}

/// Records downloads and answers with [result].
final class FakeFileDownloader implements FileDownloader {
  FakeFileDownloader({this.result = const Right(null)});

  Either<Failure, Uri?> result;
  final paths = <String>[];

  @override
  FutureEither<Uri?> downloadAndSave(
    String path, {
    required String fallbackFileName,
    Map<String, dynamic>? queryParameters,
  }) async {
    paths.add(path);
    return result;
  }
}
