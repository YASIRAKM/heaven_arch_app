import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Dialog chrome from `dialogs.css`: title and subtitle with a close
/// button, a scrolling body and a footer of actions.
///
/// On compact screens it fills the screen (UX §4: near-full-screen forms and
/// confirmations on mobile) and the footer stays pinned above the keyboard
/// and safe area. While [busy], Back,
/// Esc, the barrier and the close button cannot dismiss it, so an in-flight
/// request is never abandoned half way.
class ModuleDialogFrame extends StatelessWidget {
  const ModuleDialogFrame({
    required this.title,
    required this.child,
    required this.actions,
    required this.onClose,
    this.subtitle,
    this.busy = false,
    this.onSubmitShortcut,
    this.maxWidth = 720,
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final List<Widget> actions;
  final VoidCallback onClose;
  final bool busy;

  /// Run on Ctrl+Enter or Cmd+Enter, for keyboard users on desktop and web.
  final VoidCallback? onSubmitShortcut;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final compact = context.screenSizeClass == ScreenSize.compact;
    final fullScreen = compact;
    final content = _Content(
      frame: this,
      compact: compact,
      fill: fullScreen,
    );
    final submit = onSubmitShortcut;
    final shortcuts = submit == null
        ? content
        : CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.enter, control: true):
                  submit,
              const SingleActivator(LogicalKeyboardKey.enter, meta: true):
                  submit,
            },
            child: content,
          );
    final body = PopScope(
      canPop: !busy,
      child: Semantics(
        scopesRoute: true,
        namesRoute: true,
        explicitChildNodes: true,
        label: title,
        child: shortcuts,
      ),
    );
    if (fullScreen) {
      return Dialog.fullscreen(child: SafeArea(child: body));
    }
    final height = MediaQuery.sizeOf(context).height;
    return Dialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: compact ? 12 : 40,
        vertical: compact ? 16 : 24,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppLayout.radiusDialog),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth,
          maxHeight: height * 0.84 > 820 ? 820 : height * 0.84,
        ),
        child: body,
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({
    required this.frame,
    required this.compact,
    required this.fill,
  });

  final ModuleDialogFrame frame;
  final bool compact;

  /// Full screen: the body takes the free height so the footer is pinned.
  final bool fill;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final side = compact ? 17.0 : 22.0;
    final divider = BorderSide(color: scheme.outlineVariant);
    final header = Container(
      padding: EdgeInsets.fromLTRB(
        compact ? 4 : side,
        compact ? 8 : 16,
        compact ? 16 : 10,
        compact ? 8 : 12,
      ),
      decoration: BoxDecoration(border: Border(bottom: divider)),
      child: _Header(frame: frame, compact: compact),
    );
    final body = Padding(
      padding: EdgeInsets.symmetric(horizontal: side, vertical: 16),
      child: frame.child,
    );
    final footerPadding = EdgeInsets.fromLTRB(side, 12, side, 14);
    final footerDecoration = BoxDecoration(border: Border(top: divider));
    if (fill) {
      // Full screen: pin the mobile AppBar header and footer actions whenever
      // vertical space allows; on tight viewports (e.g. 320x480 or 320x640
      // with soft keyboard at 2x scale), let the header scroll so the form
      // stays usable without overflowing.
      return LayoutBuilder(
        builder: (context, constraints) {
          final pinHeader = constraints.maxHeight >= 520;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (pinHeader) header,
              Expanded(
                child: SingleChildScrollView(
                  child: pinHeader
                      ? body
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [header, body],
                        ),
                ),
              ),
              if (frame.actions.isNotEmpty)
                Container(
                  padding: footerPadding,
                  decoration: footerDecoration,
                  child: Row(
                    spacing: 8,
                    children: [
                      for (final action in frame.actions)
                        Expanded(child: action),
                    ],
                  ),
                ),
            ],
          );
        },
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        Flexible(child: SingleChildScrollView(child: body)),
        if (frame.actions.isNotEmpty)
          Container(
            padding: footerPadding,
            decoration: footerDecoration,
            child: Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 8,
              children: frame.actions,
            ),
          ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.frame, required this.compact});

  final ModuleDialogFrame frame;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final subtitle = frame.subtitle;
    final titleColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: compact ? 3 : 5,
      children: [
        Semantics(
          header: true,
          child: Text(
            frame.title,
            style: TextStyle(
              fontFamily: AppFonts.heading,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.03 * 18,
              color: scheme.onSurface,
            ),
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle,
            style: context.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
      ],
    );
    if (compact) {
      return Row(
        spacing: 4,
        children: [
          BackButton(onPressed: frame.busy ? null : frame.onClose),
          Expanded(child: titleColumn),
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: titleColumn,
          ),
        ),
        IconButton(
          tooltip: 'Close',
          onPressed: frame.busy ? null : frame.onClose,
          icon: const Icon(LucideIcons.x, size: 17),
        ),
      ],
    );
  }
}
