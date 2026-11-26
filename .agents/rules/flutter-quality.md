---
trigger: glob
globs: "lib/**, test/**"
description: "Flutter quality rules covering widget lifecycle, performance, layout robustness, accessibility, forms, navigation, Indian rupee formatting, security, and dependency vetting."
---
# Flutter quality rules

These add to `architecture.md`, `solid.md`, `riverpod.md`, `code-style.md`, `testing.md` and
`platforms.md`. They do not repeat them.

## Widget lifecycle
- Dispose everything you create: `TextEditingController`, `FocusNode`, `ScrollController`,
  `AnimationController`, `StreamSubscription`, `Timer`.
- After an `await` in a widget, check `context.mounted` (or `mounted` in `State`) before using `context`.
- Never do work in `build`: no requests, no controller creation, no state changes. `build` can run many times.
- Create controllers in `initState`, not as field initializers that depend on `context` or `ref`.

## Performance
- Use `const` constructors wherever possible.
- Long or unbounded lists use `ListView.builder` / `SliverList` / `GridView.builder`. Never a `Column`
  in a scroll view for server data.
- Give list items stable `ValueKey(id)` values when items can reorder, insert or be removed.
- Avoid `shrinkWrap: true` on long lists, and `Opacity` in animations (use `FadeTransition`).
- Keep rebuilds small with `select` and by pushing `Consumer` down to the part that changes.
- Paginate anything backed by a paged endpoint. Do not fetch every page up front.

## Layout robustness
- Test at 320 px wide and at 200% text scale. Nothing may overflow or clip.
- Use `Flexible`/`Expanded` for text in rows, with `maxLines` and `overflow` where text can be long.
- Wrap form pages so the keyboard never hides the focused field, and respect `SafeArea`.
- Size by constraints (`LayoutBuilder`, `ConstrainedBox`), not by fixed pixel screen assumptions.

## Accessibility
- Tap targets are at least 48×48 on touch.
- Icon-only controls need a `tooltip` or `Semantics(label: ...)`.
- Status is never conveyed by color alone: pair it with text or an icon.
- Text and icons meet WCAG AA contrast (4.5:1 for body text) in both light and dark themes.
- Respect `MediaQuery.disableAnimationsOf(context)` and never lock text scale.
- Keyboard focus order follows reading order. Every action is reachable without a pointer on desktop and web.

## Forms
- Use `Form` with `TextFormField` validators, and set `textInputAction`, `keyboardType` and `autofillHints`.
- Client validation is a convenience. The server decides. Show server field errors on the matching field.
- Keep user input after a failed submit. Disable submit while the request is in flight.

## Navigation
- Use `go_router` named routes from `routes.dart`. No `Navigator.push` for pages.
- Pass ids in the path and re-fetch on the target page. Never pass entities through `extra`: they do
  not survive a web refresh or deep link.

## Text and locale
- Currency is Indian rupees: format with `intl` (`NumberFormat.currency(locale: 'en_IN', symbol: '₹')`).
- Format dates and numbers only in presentation, through shared helpers.
- Keep user-facing strings out of domain and data. Show `Failure` messages through one shared mapper.

## Security
- Tokens only in `secureStorageProvider`. Never in logs, `SharedPreferences`, URLs or error reports.
- Never log request bodies for auth or money endpoints.
- Secrets never go in the repository or in `--dart-define` values committed to scripts.
- Web has weaker storage guarantees than native. Note that in any plan that stores credentials.

## Dependencies
- Before adding a package: confirm six-platform support, active maintenance and compatibility with
  the pinned Dart/Flutter versions. List it in the plan with the reason.
- Commit `pubspec.lock`. Do not upgrade unrelated packages in a feature change.
