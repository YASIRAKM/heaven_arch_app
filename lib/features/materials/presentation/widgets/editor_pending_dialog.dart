import 'package:flutter/material.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';

/// Stands in for an editor dialog while its choices or record load, or
/// explains why the editor cannot open.
class EditorPendingDialog extends StatelessWidget {
  const EditorPendingDialog({
    required this.title,
    required this.message,
    required this.onClose,
    this.isError = false,
    super.key,
  });

  final String title;
  final String message;
  final VoidCallback onClose;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    return ModuleDialogFrame(
      title: title,
      maxWidth: 540,
      onClose: onClose,
      actions: [
        OutlinedButton(onPressed: onClose, child: const Text('Close')),
      ],
      child: isError
          ? Callout(message: message, tone: CalloutTone.danger)
          : SizedBox(height: 160, child: LoadingState(message: message)),
    );
  }
}
