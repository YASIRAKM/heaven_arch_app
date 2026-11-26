import 'package:freezed_annotation/freezed_annotation.dart';

/// Search text and page for the project and employee pickers.
@immutable
final class PartySearchParams {
  const PartySearchParams({this.search, this.page = 1});

  final String? search;
  final int page;

  @override
  bool operator ==(Object other) =>
      other is PartySearchParams &&
      other.search == search &&
      other.page == page;

  @override
  int get hashCode => Object.hash(search, page);
}
