import 'package:flutter/material.dart';

/// How strongly an action is drawn. A screen has at most one [primary].
enum ModuleActionEmphasis { primary, secondary, quiet }

/// One user action on a module screen: a header button, a quick action, a
/// detail action or a "More actions" menu entry.
///
/// A null [onPressed] disables it. Give a [disabledReason] whenever the user
/// could not otherwise tell why, such as "Only active clients can start
/// projects". Hiding or disabling is a usability aid; the API still decides.
@immutable
final class ModuleAction {
  const ModuleAction({
    required this.label,
    required this.onPressed,
    this.icon,
    this.emphasis = ModuleActionEmphasis.secondary,
    this.disabledReason,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final ModuleActionEmphasis emphasis;
  final String? disabledReason;

  bool get enabled => onPressed != null;
}

/// Draws a [ModuleAction] as a filled, outlined or text button.
class ModuleActionButton extends StatelessWidget {
  const ModuleActionButton({required this.action, super.key});

  final ModuleAction action;

  @override
  Widget build(BuildContext context) {
    final icon = action.icon;
    final label = Text(action.label);
    final iconWidget = icon == null ? null : Icon(icon, size: 16);
    final button = switch (action.emphasis) {
      ModuleActionEmphasis.primary =>
        iconWidget == null
            ? FilledButton(onPressed: action.onPressed, child: label)
            : FilledButton.icon(
                onPressed: action.onPressed,
                icon: iconWidget,
                label: label,
              ),
      ModuleActionEmphasis.secondary =>
        iconWidget == null
            ? OutlinedButton(onPressed: action.onPressed, child: label)
            : OutlinedButton.icon(
                onPressed: action.onPressed,
                icon: iconWidget,
                label: label,
              ),
      ModuleActionEmphasis.quiet =>
        iconWidget == null
            ? TextButton(onPressed: action.onPressed, child: label)
            : TextButton.icon(
                onPressed: action.onPressed,
                icon: iconWidget,
                label: label,
              ),
    };
    final reason = action.disabledReason;
    if (action.enabled || reason == null) return button;
    return Tooltip(
      message: reason,
      child: Semantics(hint: reason, child: button),
    );
  }
}
