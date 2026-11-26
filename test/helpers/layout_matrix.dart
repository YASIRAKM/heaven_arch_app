import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'pump_app.dart';

/// One screen condition a widget must lay out under without overflow.
final class LayoutCase {
  const LayoutCase(
    this.size, {
    this.textScale = 1,
    this.themeMode = ThemeMode.light,
    this.keyboardInset = 0,
  });

  final Size size;
  final double textScale;
  final ThemeMode themeMode;
  final double keyboardInset;

  String get label =>
      '${size.width.toInt()}x${size.height.toInt()} '
      'scale $textScale ${themeMode.name}'
      '${keyboardInset > 0 ? ' keyboard' : ''}';
}

/// Widths 320, 800 and 1280 in both themes at 1.0 and 2.0 text scale, plus a
/// short screen and an open keyboard, which is where forms usually break.
final layoutMatrix = <LayoutCase>[
  for (final width in [320.0, 800.0, 1280.0])
    for (final scale in [1.0, 2.0])
      for (final mode in [ThemeMode.light, ThemeMode.dark])
        LayoutCase(Size(width, 800), textScale: scale, themeMode: mode),
  const LayoutCase(Size(320, 480), textScale: 2),
  const LayoutCase(Size(320, 640), textScale: 2, keyboardInset: 300),
];

/// Registers one test per [layoutMatrix] entry. A layout overflow surfaces as
/// a test exception, so a clean pump is the assertion.
void testLayoutMatrix(String description, Widget Function() build) {
  for (final layout in layoutMatrix) {
    testWidgets('$description lays out at ${layout.label}', (tester) async {
      tester.view.physicalSize = layout.size;
      tester.view.devicePixelRatio = 1;
      tester.view.viewInsets = FakeViewPadding(bottom: layout.keyboardInset);
      addTearDown(tester.view.reset);

      await tester.pumpApp(
        Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(layout.textScale),
            ),
            child: build(),
          ),
        ),
        themeMode: layout.themeMode,
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  }
}
