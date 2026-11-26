import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

import 'module_fakes.dart';

void main() {
  test('selectAt reports the typed value, even through a wider type', () {
    SampleFilter? chosen;
    final ModuleOptionSet<Object?> set = ModuleOptionSet<SampleFilter>(
      options: const [
        ModuleOption(value: SampleFilter.all, label: 'All clients'),
        ModuleOption(value: SampleFilter.active, label: 'Active'),
      ],
      selected: SampleFilter.all,
      onChanged: (value) => chosen = value,
    );

    final selectedBefore = set.selectedIndex;
    set.selectAt(1);

    expect(chosen, SampleFilter.active);
    expect(selectedBefore, 0);
  });
}
