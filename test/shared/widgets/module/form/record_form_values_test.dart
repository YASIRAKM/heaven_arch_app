import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

import '../module_fakes.dart';

void main() {
  const amount = NumberFieldSpec(key: 'amount', label: 'Amount');
  const category = SelectFieldSpec<SampleCategory>(
    key: 'category',
    label: 'Category',
    options: [
      ModuleOption(value: SampleCategory.newBuilding, label: 'New Building'),
    ],
  );

  test('reads back each value with its type', () {
    final values = const RecordFormValues.empty()
        .set(amount, Decimal.parse('12.50'))
        .set(category, SampleCategory.newBuilding);

    expect(values.get<Decimal>(amount), Decimal.parse('12.5'));
    expect(
      values.get<SampleCategory>(category),
      SampleCategory.newBuilding,
    );
  });

  test('setting null removes a value', () {
    final values = const RecordFormValues.empty()
        .set(amount, Decimal.one)
        .set(amount, null);
    expect(values.has(amount), isFalse);
  });

  test('equal values compare equal', () {
    final a = const RecordFormValues.empty().set(amount, Decimal.one);
    final b = const RecordFormValues.empty().set(amount, Decimal.one);
    expect(a, b);
    expect(a.hashCode, b.hashCode);
  });
}
