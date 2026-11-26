import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/features/files/domain/entities/file_info.dart';
import 'package:heavens_architecture/features/files/presentation/providers/files_feature_providers.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'file_controllers.g.dart';

/// A stored file's metadata for the file viewer (`GET /files/{id}/info`).
@Riverpod(retry: noAutoRetry)
class FileInfoController extends _$FileInfoController {
  @override
  Future<FileInfo> build(String fileId) async =>
      resultToFuture(await ref.watch(getFileInfoProvider).call(fileId));
}

/// What a finished file action did, for the page's confirmation message.
enum FileActionOutcome {
  /// The file was handed to the browser or the app that opens it.
  opened,

  /// The file was saved on the device.
  saved,

  /// The save reported no location: the user closed the dialog, or (on web)
  /// the browser took over the download. The page stays silent.
  noLocation,
}

/// Opens or saves files. One action at a time: a second tap while one is
/// running is ignored, so a slow download is not started twice.
@riverpod
class FileActionController extends _$FileActionController {
  @override
  MutationState<FileActionOutcome> build() => const MutationState.idle();

  Future<void> open(String fileId) => _run(() async {
    final result = await ref.read(openFileProvider).call(fileId);
    return result.map((_) => FileActionOutcome.opened);
  });

  Future<void> save(String fileId) => _run(() async {
    final result = await ref.read(saveFileProvider).call(fileId);
    return result.map(_saved);
  });

  Future<void> saveShared(String token) => _run(() async {
    final result = await ref.read(saveSharedFileProvider).call(token);
    return result.map(_saved);
  });

  // On web a browser download can report no location even when it worked;
  // the save contract treats null as "cancelled or no path".
  static FileActionOutcome _saved(Uri? location) =>
      location == null ? FileActionOutcome.noLocation : FileActionOutcome.saved;

  Future<void> _run(
    Future<Either<Failure, FileActionOutcome>> Function() action,
  ) async {
    if (state.isRunning) return;
    state = state.running();
    final result = await action();
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => MutationState(failure: failure),
      (outcome) => MutationState(result: outcome),
    );
  }
}
