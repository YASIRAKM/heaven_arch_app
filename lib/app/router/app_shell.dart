import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/app_navigation.dart';
import 'package:heavens_architecture/app/router/shell/module_navigation.dart';
import 'package:heavens_architecture/app/router/shell/shell_top_bar.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/account_menu_button.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/adaptive_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/brand_lockup.dart';

/// WorkLedger's shell: four destinations with their nested modules
/// (`AppShell.tsx`). Bottom bar on compact, collapsed rail on medium, and an
/// extended rail with the module list on expanded. Destinations and modules
/// come from [AppNavigation]; modules the role cannot read are hidden.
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

  /// Ctrl+K or ⌘K, as the prototype. Opens the compact search row first.
  void _focusSearch() {
    if (!_isSearchOpen) setState(() => _isSearchOpen = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _searchFocus.requestFocus();
    });
  }

  void _selectDestination(int index) {
    final shell = widget.navigationShell;
    shell.goBranch(index, initialLocation: index == shell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final role = ref.watch(currentUserRoleProvider);
    final size = context.screenSizeClass;
    final destination =
        PrimaryDestination.values[widget.navigationShell.currentIndex];
    final modules = AppNavigation.itemsFor(destination, role);
    final showModules = modules.length > 1;
    final expanded = size == ScreenSize.expanded;

    final body = Column(
      children: [
        ShellTopBar(
          section: destination.label,
          title: AppNavigation.titleFor(widget.location),
          size: size,
          searchFocus: _searchFocus,
          isSearchOpen: _isSearchOpen,
          onToggleSearch: _toggleSearch,
          account: const AccountMenuButton(),
        ),
        if (showModules && !expanded)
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
      },
      child: Focus(
        autofocus: true,
        child: AdaptiveScaffold(
          destinations: _destinations,
          selectedIndex: widget.navigationShell.currentIndex,
          onDestinationSelected: _selectDestination,
          railLeading: expanded
              ? const Padding(
                  padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: BrandLockup(),
                )
              : null,
          railTrailing: expanded && showModules
              ? ModuleNavList(
                  heading: destination.modulesHeading,
                  items: modules,
                  location: widget.location,
                  onSelected: context.go,
                )
              : null,
          body: size == ScreenSize.compact
              ? SafeArea(bottom: false, child: body)
              : body,
        ),
      ),
    );
  }
}
