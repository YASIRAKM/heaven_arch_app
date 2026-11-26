import 'package:flutter/foundation.dart';

/// One typed choice: a filter, a sub-view, a workspace tab or a select
/// option. [value] is the feature's own type, usually an enum.
@immutable
final class ModuleOption<V> {
  const ModuleOption({required this.value, required this.label, this.count});

  final V value;
  final String label;

  /// A small count beside the label, such as bills awaiting review.
  final int? count;
}

/// A set of [ModuleOption]s with one selected, for filter chips, sub-view
/// switchers and workspace tabs.
///
/// Shared widgets hold sets as `ModuleOptionSet<Object?>`. The callback is
/// therefore private and only called through [selectAt], inside the set's
/// real type, because reading a `ValueChanged<V>` field through a wider type
/// fails at run time in Dart.
@immutable
final class ModuleOptionSet<V> {
  const ModuleOptionSet({
    required this.options,
    required this.selected,
    required ValueChanged<V> onChanged,
  }) : _onChanged = onChanged;

  final List<ModuleOption<V>> options;
  final V selected;
  final ValueChanged<V> _onChanged;

  /// Index of [selected], or -1 when it is not one of [options].
  int get selectedIndex => options.indexWhere((o) => o.value == selected);

  void selectAt(int index) => _onChanged(options[index].value);
}
