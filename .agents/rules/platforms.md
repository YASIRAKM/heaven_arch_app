---
trigger: always_on
description: "Multi-platform rules for mobile, web, and desktop in Heavens Architecture (no dart:io, breakpoints, storage, plugins)."
---
# Multi-platform rules (mobile · web · desktop)

- **No `dart:io` in shared code.** It breaks web builds. Use `PlatformInfo`
  (`platformInfoProvider`) for platform checks. If you truly need platform APIs, put them behind
  an interface with conditional imports (`if (dart.library.js_interop)`).
- Never branch on `Platform.isX` in widgets. Branch on **screen size** (`context.screenSizeClass`,
  `ResponsiveLayout`) for layout and on `PlatformInfo` for capabilities.
- Breakpoints (`shared/responsive/breakpoints.dart`): compact < 600 ≤ medium < 1024 ≤ expanded.
  - compact: bottom `NavigationBar`, single column
  - medium: collapsed `NavigationRail`, up to 2 panes
  - expanded: extended `NavigationRail`, multi-pane and master-detail allowed
  `AdaptiveScaffold` already handles this. Register top-level destinations in `app/router/app_shell.dart`.
- Constrain content width on large screens (e.g. `ConstrainedBox(maxWidth: 840)`) so forms and
  text don't stretch across a desktop monitor.
- Desktop and web: support mouse hover, keyboard focus and traversal, `Shortcuts`/`Actions` for primary actions,
  and text selection where it makes sense. Don't rely on swipe-only gestures.
- Web: routes must be deep-linkable (`go_router` paths). Don't keep critical state only in memory; it must survive a refresh.
- Storage: `localStorageProvider` (SharedPreferences, which is `localStorage` on web) for non-sensitive data,
  `secureStorageProvider` for tokens and secrets.
- Plugins: before adding a package, check that it supports **all six platforms** on pub.dev.
  If it doesn't, wrap it behind an interface and provide a fallback implementation.
- iOS and macOS builds can't be verified on this Windows machine. Keep platform folders untouched
  unless a plugin's setup requires it, and note any required Xcode or entitlement steps in README.
