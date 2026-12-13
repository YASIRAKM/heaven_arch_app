import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';

/// Identity card at the top of a profile (`.profile-summary-card`):
/// monogram, kicker, name, place, status and quick actions.
class ProfileSummaryCard extends StatelessWidget {
  const ProfileSummaryCard({
    required this.kicker,
    required this.title,
    this.subtitle,
    this.status,
    this.actions = const [],
    super.key,
  });

  /// Upper-case label, such as "CLIENT PROFILE".
  final String kicker;
  final String title;
  final String? subtitle;

  /// Usually a `StatusBadge`.
  final Widget? status;
  final List<ModuleAction> actions;

  /// Up to two initials from [name], as the prototype draws them.
  static String monogram(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    final letters = parts.map((p) => p.characters.first.toUpperCase()).join();
    return letters.characters.take(2).toString();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final compact = context.screenSizeClass == ScreenSize.compact;
    final status = this.status;
    final identity = Row(
      spacing: 14,
      children: [
        ExcludeSemantics(
          child: Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              monogram(title),
              style: TextStyle(
                fontFamily: AppFonts.heading,
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: scheme.primary,
              ),
            ),
          ),
        ),
        Expanded(child: _Identity(card: this)),
        if (status != null && !compact) status,
      ],
    );
    Wrap buildButtons(WrapAlignment alignment) => Wrap(
      alignment: alignment,
      runAlignment: alignment,
      spacing: 7,
      runSpacing: 7,
      children: [
        for (final action in actions) ModuleActionButton(action: action),
      ],
    );
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(AppLayout.radiusCard + 1),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scaledBreak = MediaQuery.textScalerOf(context).scale(420);
          if (compact ||
              constraints.maxWidth < scaledBreak ||
              actions.isEmpty) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                identity,
                if (status != null && compact) status,
                if (actions.isNotEmpty) buildButtons(WrapAlignment.start),
              ],
            );
          }
          return Row(
            spacing: 14,
            children: [
              Expanded(child: identity),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: constraints.maxWidth * 0.5,
                ),
                child: buildButtons(WrapAlignment.end),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Identity extends StatelessWidget {
  const _Identity({required this.card});

  final ProfileSummaryCard card;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final subtitle = card.subtitle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 3,
      children: [
        Text(
          card.kicker.toUpperCase(),
          style: context.textTheme.labelSmall?.copyWith(
            color: context.tokens.success,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
        Text(
          card.title,
          style: TextStyle(
            fontFamily: AppFonts.heading,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: scheme.onSurface,
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle,
            style: context.textTheme.labelSmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
