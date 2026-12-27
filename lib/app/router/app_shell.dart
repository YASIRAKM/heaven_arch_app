import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/app_navigation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/router/shell/all_features_dialog.dart';
import 'package:heavens_architecture/app/router/shell/module_navigation.dart';
import 'package:heavens_architecture/app/router/shell/shell_top_bar.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/account_menu_button.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/adaptive_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/brand_lockup.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// WorkLedger's shell: Home dashboard plus four domain destinations.
/// - Compact (mobile): mobile AppBar with Back button on non-home/detail
///   screens, bottom NavigationBar, and an All Features FAB.
/// - Medium: collapsed rail with module chips and top-bar Features button.
/// - Expanded (Web/Desktop): extended rail showing all permitted modules
///   grouped by section, plus top-bar Features switcher (`Ctrl+J` / `⌘J`).
class AppShell extends ConsumerStatefulWidget {
  const AppShell({
    required this.navigationShell,
    required this.location,
    super.key,
  });

  final StatefulNavigationShell navigationShell;

  /// The current path, for the title and the active module.
  final String location;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  final _searchFocus = FocusNode(debugLabel: 'global search');
  bool _isSearchOpen = false;

  static final List<AdaptiveDestination> _destinations = [
    for (final d in PrimaryDestination.values)
      AdaptiveDestination(label: d.label, icon: d.icon, selectedIcon: d.icon),
  ];

  @override
  void dispose() {
    _searchFocus.dispose();
    super.dispose();
  }

  void _toggleSearch() => setState(() => _isSearchOpen = !_isSearchOpen);

  /// Ctrl+K or ⌘K focuses the workspace search.
  void _focusSearch() {
    if (!_isSearchOpen) setState(() => _isSearchOpen = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _searchFocus.requestFocus();
    });
  }

  /// Ctrl+J or ⌘J opens the All Features quick switcher.
  void _openAllFeatures() => showAllFeaturesDialog(context);

  void _handleMobileBack() {
    final back = ReturnContext.fromUri(GoRouterState.of(context).uri);
    if (back != null) {
      context.go(back.path);
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.dashboard);
    }
  }

  void _selectDestination(int index) {
    final shell = widget.navigationShell;
    shell.goBranch(index, initialLocation: index == shell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final role = ref.watch(currentUserRoleProvider);
    final size = context.screenSizeClass;
    final compact = size == ScreenSize.compact;
    final expanded = size == ScreenSize.expanded;
    final destination =
        PrimaryDestination.values[widget.navigationShell.currentIndex];
    final modules = AppNavigation.itemsFor(destination, role);
    final showCompactStrip = modules.length > 1;
    final showMobileBack =
        compact && (widget.location != AppRoutes.dashboard || context.canPop());
    final allSections = AppNavigation.allSectionsFor(
      role,
      includeHome: false,
    );

    final body = Column(
      children: [
        ShellTopBar(
          section: destination.label,
          title: AppNavigation.titleFor(widget.location),
          size: size,
          searchFocus: _searchFocus,
          isSearchOpen: _isSearchOpen,
          onToggleSearch: _toggleSearch,
          onBack: showMobileBack ? _handleMobileBack : null,
          onOpenAllFeatures: _openAllFeatures,
          account: const AccountMenuButton(),
        ),
        if (showCompactStrip && !expanded)
          ModuleNavStrip(
            label: '${destination.label} module views',
            items: modules,
            location: widget.location,
            onSelected: context.go,
          ),
        Expanded(child: widget.navigationShell),
      ],
    );

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyK, control: true):
            _focusSearch,
        const SingleActivator(LogicalKeyboardKey.keyK, meta: true):
            _focusSearch,
        const SingleActivator(LogicalKeyboardKey.keyJ, control: true):
            _openAllFeatures,
        const SingleActivator(LogicalKeyboardKey.keyJ, meta: true):
            _openAllFeatures,
      },
      child: Focus(
        autofocus: true,
        child: AdaptiveScaffold(
          destinations: _destinations,
          selectedIndex: widget.navigationShell.currentIndex,
          onDestinationSelected: _selectDestination,
          floatingActionButton: compact
              ? FloatingActionButton(
                  tooltip: 'All features',
                  onPressed: _openAllFeatures,
                  child: const Icon(LucideIcons.layoutGrid),
                )
              : null,
          railLeading: expanded
              ? const Padding(
                  padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: BrandLockup(),
                )
              : null,
          railTrailing: expanded && allSections.isNotEmpty
              ? ModuleNavList(
                  sections: allSections,
                  location: widget.location,
                  onSelected: context.go,
                )
              : null,
          body: compact ? SafeArea(bottom: false, child: body) : body,
        ),
      ),
    );
  }
}
