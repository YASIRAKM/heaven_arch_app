import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/materials/domain/calculations/voice_bill_parser.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';

void main() {
  const vendors = [
    VendorOption(id: 'v-1', name: 'Kaveri Hardware', isArchived: false),
    VendorOption(id: 'v-2', name: 'Malabar Steels', isArchived: false),
  ];

  test('parses pure Malayalam multi-item bill with number words and charges', () {
    final parsed = VoiceBillParser.parse(
      'അമ്പത് ചാക്ക് സിമന്റ് 498 രൂപ വീതം, രണ്ട് ലോഡ് എംസാൻഡ് ആകെ 9000 രൂപ, വണ്ടിക്കൂലി 500 രൂപ കാവേരി ഹാർഡ്‌വെയറിൽ നിന്ന് ഇന്ന്',
      vendors: vendors,
      today: DateTime.utc(2026, 12, 18),
    );

    expect(parsed.detectedLanguage, DetectedTranscriptLanguage.malayalam);
    expect(parsed.billDate, DateTime.utc(2026, 12, 18));
    expect(parsed.vendorName, contains('കാവേരി'));
    expect(parsed.freight, Decimal.fromInt(500));
    expect(parsed.lines, hasLength(2));

    expect(parsed.lines[0].itemName, 'Cement');
    expect(parsed.lines[0].quantity, Decimal.fromInt(50));
    expect(parsed.lines[0].unit, 'BAG');
    expect(parsed.lines[0].rate, Decimal.fromInt(498));

    expect(parsed.lines[1].itemName, 'M-Sand');
    expect(parsed.lines[1].quantity, Decimal.fromInt(2));
    expect(parsed.lines[1].unit, 'LOAD');
    expect(parsed.lines[1].rate, Decimal.fromInt(4500));
  });

  test('parses English voice transcript and matches directory vendor', () {
    final parsed = VoiceBillParser.parse(
      'Bill no 104 from Kaveri Hardware yesterday, 50 bags OPC cement at 498 and 200 kg TMT steel at 72, loading 300',
      vendors: vendors,
      today: DateTime.utc(2026, 12, 18),
    );

    expect(parsed.detectedLanguage, DetectedTranscriptLanguage.english);
    expect(parsed.vendorId, 'v-1');
    expect(parsed.vendorName, 'Kaveri Hardware');
    expect(parsed.billNumber, '104');
    expect(parsed.billDate, DateTime.utc(2026, 12, 17));
    expect(parsed.loading, Decimal.fromInt(300));
    expect(parsed.lines, hasLength(2));

    expect(parsed.lines[0].itemName, 'OPC Cement');
    expect(parsed.lines[0].quantity, Decimal.fromInt(50));
    expect(parsed.lines[0].unit, 'BAG');
    expect(parsed.lines[0].rate, Decimal.fromInt(498));

    expect(parsed.lines[1].itemName, 'TMT Steel');
    expect(parsed.lines[1].quantity, Decimal.fromInt(200));
    expect(parsed.lines[1].unit, 'KG');
    expect(parsed.lines[1].rate, Decimal.fromInt(72));
  });

  test('parses mixed Malayalam and English transcript with return line', () {
    final parsed = VoiceBillParser.parse(
      'Malabar Steels: 100 കിലോ കമ്പി 68 രൂപ വീതം പിന്നെ 10 ബാഗ് Cement return 490',
      vendors: vendors,
      today: DateTime.utc(2026, 12, 18),
    );

    expect(parsed.detectedLanguage, DetectedTranscriptLanguage.mixed);
    expect(parsed.vendorId, 'v-2');
    expect(parsed.lines, hasLength(2));

    expect(parsed.lines[0].itemName, 'Steel');
    expect(parsed.lines[0].quantity, Decimal.fromInt(100));
    expect(parsed.lines[0].unit, 'KG');
    expect(parsed.lines[0].rate, Decimal.fromInt(68));
    expect(parsed.lines[0].isReturn, isFalse);

    expect(parsed.lines[1].itemName, 'Cement');
    expect(parsed.lines[1].quantity, Decimal.fromInt(10));
    expect(parsed.lines[1].unit, 'BAG');
    expect(parsed.lines[1].rate, Decimal.fromInt(490));
    expect(parsed.lines[1].isReturn, isTrue);

    final draft = parsed.toCaptureDraft(projectId: 'p-1');
    expect(draft.projectId, 'p-1');
    expect(draft.vendorId, 'v-2');
    expect(draft.lines, hasLength(2));
  });
}
