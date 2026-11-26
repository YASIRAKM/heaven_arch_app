import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/quotations/domain/calculations/quotation_preview_calculator.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_line_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_kind.dart';

Decimal d(String v) => Decimal.parse(v);

QuotationLineDraft _line(String no, String labor, String material) =>
    QuotationLineDraft(
      itemNo: no,
      description: no,
      laborAmount: d(labor),
      materialAmount: d(material),
      sortOrder: 0,
    );

QuotationPhaseDraft _phase(
  String name,
  QuotationPhaseKind kind,
  List<QuotationLineDraft> lines,
) => QuotationPhaseDraft(name: name, kind: kind, sortOrder: 0, lines: lines);

/// `DefaultQuotationTemplate.Phases` from
/// `HeavenArchitecture.Domain/Calculations/QuotationCalculator.cs`.
final List<QuotationPhaseDraft> _sampleTemplate = [
  _phase('RCC Belt', QuotationPhaseKind.construction, [
    _line('1.1', '20000', '40000'),
    _line('1.2', '4000', '2000'),
  ]),
  _phase('Super Structure', QuotationPhaseKind.construction, [
    _line('2.1', '9500', '80000'),
    _line('2.2', '45000', '120000'),
  ]),
  _phase('Bay Window Structure', QuotationPhaseKind.construction, [
    _line('3.1', '6000', '8500'),
  ]),
  _phase('RCC Lintel, M-20', QuotationPhaseKind.construction, [
    _line('4.1', '50000', '60000'),
  ]),
  _phase('RCC Roof Slab, M-20', QuotationPhaseKind.construction, [
    _line('5.1', '60000', '80000'),
    _line('5.2', '15000', '20000'),
  ]),
  _phase('Parapet Wall', QuotationPhaseKind.construction, [
    _line('6.1', '3200', '4500'),
  ]),
  _phase('Design / Permissions', QuotationPhaseKind.designPermission, [
    _line('7.1', '0', '3000'),
    _line('7.2', '0', '8500'),
    _line('7.3', '0', '17000'),
  ]),
];

void main() {
  group('parity with QuotationAndBillTests.cs', () {
    test('default template reproduces the sample 6,56,200 total', () {
      final t = QuotationPreviewCalculator.calculate(_sampleTemplate);

      expect(t.constructionLaborSubtotal, d('212700'));
      expect(t.constructionMaterialSubtotal, d('415000'));
      expect(t.designFees, d('28500'));
      expect(t.totalLabor, d('212700'));
      expect(t.totalMaterialsAndDesign, d('443500'));
      expect(t.grandTotal, d('656200'));
    });

    test('phase subtotals and design fees stay separate', () {
      final t = QuotationPreviewCalculator.calculate(_sampleTemplate);

      expect(t.phases, hasLength(7));
      expect(t.phases.first.laborSubtotal, d('24000'));
      expect(t.phases.first.materialSubtotal, d('42000'));
      expect(t.phases.first.subtotal, d('66000'));
      expect(t.phases.last.subtotal, d('28500'));
      expect(t.phases.last.laborSubtotal, Decimal.zero);
    });
  });

  test('rounds each amount to paise, half away from zero', () {
    final t = QuotationPreviewCalculator.calculate([
      _phase('A', QuotationPhaseKind.construction, [
        _line('1', '0.005', '0.004'),
      ]),
    ]);

    expect(t.phases.single.laborSubtotal, d('0.01'));
    expect(t.phases.single.materialSubtotal, Decimal.zero);
    expect(t.grandTotal, d('0.01'));
  });

  test('roundMoney rounds negative halves away from zero', () {
    expect(QuotationPreviewCalculator.roundMoney(d('-1.005')), d('-1.01'));
    expect(QuotationPreviewCalculator.roundMoney(d('2.675')), d('2.68'));
  });

  test('empty input previews zero instead of throwing', () {
    final t = QuotationPreviewCalculator.calculate(const []);

    expect(t.grandTotal, Decimal.zero);
    expect(t.phases, isEmpty);
  });
}
