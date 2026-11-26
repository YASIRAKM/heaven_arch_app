import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/files/presentation/providers/file_controllers.dart';
import 'package:heavens_architecture/features/files/presentation/widgets/file_viewer_view.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';

/// The file viewer route (`/files/:fileId`). The id comes from the path and
/// the details are re-fetched, so a refresh or deep link works.
class FileViewerPage extends ConsumerWidget {
  const FileViewerPage({required this.fileId, super.key});

  final String fileId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(fileActionControllerProvider, (previous, next) {
      if (previous?.isRunning != true || next.isRunning) return;
      final message = switch (next.result) {
        FileActionOutcome.opened => 'Opened in a new window.',
        FileActionOutcome.saved => 'File saved.',
        FileActionOutcome.noLocation || null => null,
      };
      if (message != null) context.showSnackBar(message);
    });
    final action = ref.watch(fileActionControllerProvider);
    final failure = action.failure;
    final actions = ref.read(fileActionControllerProvider.notifier);
    void back() =>
        context.canPop() ? context.pop() : context.go(AppRoutes.home);

    return Scaffold(
      appBar: AppBar(
        title: const Text('File'),
        leading: BackButton(onPressed: back),
      ),
      body: SafeArea(
        child: FileViewerView(
          info: ref.watch(fileInfoControllerProvider(fileId)),
          isBusy: action.isRunning,
          actionError: failure == null ? null : failureMessage(failure),
          onOpen: () => actions.open(fileId),
          onSave: () => actions.save(fileId),
          onRetry: () => ref.invalidate(fileInfoControllerProvider(fileId)),
          onBack: back,
        ),
      ),
    );
  }
}
