import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wire_fixture.g.dart';

/// Test-only model proving the shared converters and the `build.yaml` options
/// (camelCase, nulls kept) work in generated code.
@JsonSerializable()
class WireFixture {
  const WireFixture({
    required this.netAmount,
    required this.rate,
    required this.billDate,
    required this.dueDate,
    required this.createdAtUtc,
    required this.postedAtUtc,
  });

  factory WireFixture.fromJson(Map<String, dynamic> json) =>
      _$WireFixtureFromJson(json);

  @DecimalConverter()
  final Decimal netAmount;
  @NullableDecimalConverter()
  final Decimal? rate;
  @DateOnlyConverter()
  final DateTime billDate;
  @NullableDateOnlyConverter()
  final DateTime? dueDate;
  @UtcDateTimeConverter()
  final DateTime createdAtUtc;
  @NullableUtcDateTimeConverter()
  final DateTime? postedAtUtc;

  Map<String, dynamic> toJson() => _$WireFixtureToJson(this);
}
