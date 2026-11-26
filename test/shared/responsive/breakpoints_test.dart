import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';

void main() {
  test('fromWidth maps widths to size classes', () {
    expect(Breakpoints.fromWidth(360), ScreenSize.compact);
    expect(Breakpoints.fromWidth(600), ScreenSize.medium);
    expect(Breakpoints.fromWidth(1023), ScreenSize.medium);
    expect(Breakpoints.fromWidth(1440), ScreenSize.expanded);
  });
}
