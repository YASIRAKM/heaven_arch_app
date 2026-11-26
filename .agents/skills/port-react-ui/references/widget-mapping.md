# React to Flutter mapping

## Contents
- State and effects
- Routing
- Layout and CSS
- Accessibility and input
- WorkLedger components

## State and effects
| React | Flutter |
|---|---|
| `useState` for local UI (open panel, selected tab) | `StatefulWidget` field |
| `useState` shared or surviving navigation | Riverpod `Notifier` (added during wiring) |
| Props | Constructor parameters |
| Prop drilling of `role`, `globalSearch` | Providers read by the Page, not passed through every View |
| `useEffect` on mount and cleanup | `initState` and `dispose` |
| `useEffect` on a changing value | `ref.listen`, or `didUpdateWidget` |
| `useMemo` | Derived provider or `select`. In a View, compute from inputs. |
| `useRef` to a DOM node | `FocusNode`, `ScrollController`, `GlobalKey` |
| `CustomEvent` toast (`announce`) | `ScaffoldMessenger` from `ref.listen` |
| `localStorage` theme | Existing `theme_mode_controller.dart` |
| Conditional `&&` rendering | `if` in a collection literal |
| `.map()` over rows | `ListView.builder` for server data |

## Routing
| React Router | go_router |
|---|---|
| `<Route path>` | `GoRoute` with a path from `routes.dart` |
| `:projectId`, `:tab` | `state.pathParameters` |
| `<Navigate replace>` | `redirect` |
| `useNavigate` | `context.goNamed` for destinations, `pushNamed` for drill-down |
| `useSearchParams` | `state.uri.queryParameters` |
| Shell layout | `StatefulShellRoute` and `app_shell.dart` |

## Layout and CSS
| CSS | Flutter |
|---|---|
| `display: flex` | `Row` / `Column` with `Expanded` or `Flexible` |
| `gap` | `spacing:` on `Row` / `Column`, or `Wrap(spacing:)` |
| `flex-wrap` | `Wrap` |
| `display: grid` with `auto-fit` | `LayoutBuilder` computing columns, then `Wrap` or a grid |
| `max-width` | `ConstrainedBox` |
| `overflow: auto` | `SingleChildScrollView` or a scrollable list |
| `position: sticky` | `SliverPersistentHeader` / `SliverAppBar(pinned: true)` |
| `position: absolute` | `Stack` and `Positioned` |
| `@media (max-width)` | `context.screenSizeClass`, `ResponsiveLayout` |
| `clamp(24px, 2vw, 31px)` | One size per screen class, defined in the theme |
| `border-radius`, `box-shadow`, `border` | `BoxDecoration` or theme shapes, from tokens |
| `letter-spacing: -.045em` | `letterSpacing: -0.045 * fontSize` (Flutter uses logical pixels) |
| `:hover`, `:focus-visible`, `:disabled` | `WidgetStateProperty`, `InkWell`, `MouseRegion` |
| `transition` | `AnimatedContainer`, `AnimatedSwitcher` |
| `white-space: nowrap`, ellipsis | `maxLines: 1`, `TextOverflow.ellipsis` |
| `font-variant-numeric: tabular-nums` | `FontFeature.tabularFigures()` |

## Accessibility and input
| Web | Flutter |
|---|---|
| `aria-label` | `Semantics(label:)` or `tooltip:` |
| `aria-hidden` | `ExcludeSemantics` |
| `aria-live` | Snackbar, or a live-region `Semantics` |
| `role="region"`, headings | `Semantics(header: true)` for titles |
| `tabIndex`, focus order | `Focus`, `FocusTraversalGroup` |
| `.visually-hidden` text | `Semantics(label:)` with no visual text |
| Ctrl/Cmd+K | `CallbackShortcuts` or `Shortcuts`/`Actions` at shell level |
| `prefers-reduced-motion` | `MediaQuery.disableAnimationsOf(context)` |

## WorkLedger components
| React | Flutter | Notes |
|---|---|---|
| `AppShell` | `app_shell.dart` with `AdaptiveScaffold` | Four destinations. Nested items become secondary navigation in the destination, not more rail items. |
| Global search | Shell search field | Ctrl/Cmd+K focuses it. |
| `DemoBanner` | Not ported | Demo only |
| Role select | Not ported | Role comes from the session |
| `PageHeader` | `shared/widgets/page_header.dart` | Actions wrap below the title on compact |
| `MetricGrid` | `shared/widgets/metric_grid.dart` | Column count depends on width |
| `StatusBadge` | `shared/widgets/status_badge.dart` | Takes a tone. Each feature maps its enum to a tone with an exhaustive `switch`. |
| `Callout` | `shared/widgets/callout.dart` | Info and warning tones |
| `DataTable` | `shared/widgets/records_table.dart` | Scrollable table on expanded, card list on compact, with an empty state |
| `ToastHub` | Snackbars | One shared helper |
| Dialogs in `dialogs.css` | `showDialog` on expanded, full-screen or bottom sheet on compact | Back or Esc closes unless a request is in flight |
| `ModulePage` | Per-feature pages | Do not port the generic engine |
| `ProjectWorkspace` tabs | Route-driven tabs | `:tab` in the URL so tabs deep-link |
