import 'package:flutter/foundation.dart';

/// Directory metrics, both from the server's paging totals.
@immutable
final class EmployeeCounts {
  const EmployeeCounts({required this.active, required this.inactive});

  final int active;
  final int inactive;

  @override
  bool operator ==(Object other) =>
      other is EmployeeCounts &&
      other.active == active &&
      other.inactive == inactive;

  @override
  int get hashCode => Object.hash(active, inactive);
}
