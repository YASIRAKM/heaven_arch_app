import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/materials/domain/calculations/material_bill_calculator.dart';
import 'package:heavens_architecture/features/materials/domain/entities/bill_line_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft_line.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';

/// Which script/language was detected in the voice transcript.
enum DetectedTranscriptLanguage {
  english('English'),
  malayalam('Malayalam'),
  mixed('Malayalam + English'),
  unknown('Not detected')
  ;

  const DetectedTranscriptLanguage(this.label);

  final String label;
}

/// Structured material-bill extraction produced from a spoken or typed
/// Malayalam / English / mixed voice transcript.
final class ParsedVoiceBill {
  const ParsedVoiceBill({
    required this.detectedLanguage,
    required this.lines,
    required this.freight,
    required this.loading,
    this.vendorId,
    this.vendorName,
    this.billNumber,
    this.billDate,
    this.notes,
  });

  final DetectedTranscriptLanguage detectedLanguage;
  final String? vendorId;
  final String? vendorName;
  final String? billNumber;
  final DateTime? billDate;
  final Decimal freight;
  final Decimal loading;
  final List<BillLineInput> lines;
  final String? notes;

  bool get hasBillData =>
      lines.isNotEmpty ||
      vendorId != null ||
      vendorName != null ||
      billNumber != null ||
      billDate != null ||
      freight > Decimal.zero ||
      loading > Decimal.zero;

  CaptureDraft toCaptureDraft({String? projectId}) => CaptureDraft(
    vendorId: vendorId,
    vendorName: vendorName,
    projectId: projectId,
    billNumber: billNumber,
    date: billDate,
    category: null,
    freight: freight,
    loading: loading,
    otherCharges: Decimal.zero,
    otherAdjustment: Decimal.zero,
    rounding: Decimal.zero,
    lines: [
      for (final line in lines)
        CaptureDraftLine(
          itemName: line.itemName,
          quantity: line.quantity,
          unit: line.unit,
          rate: line.rate,
          isReturn: line.isReturn,
        ),
    ],
    expenseKind: null,
    expenseName: null,
    amount: null,
    notes: notes,
  );
}

/// Parses Malayalam, English, and mixed (Manglish) voice transcripts into a
/// structured material bill draft (`CaptureDraft` lines + vendor + charges).
abstract final class VoiceBillParser {
  static final RegExp _malayalamScript = RegExp(r'[\u0D00-\u0D7F]');
  static final RegExp _latinScript = RegExp('[A-Za-z]');
  static final RegExp _numberToken = RegExp(
    r'(?:rs\.?|inr|rupees|₹|രൂപ(?:യ്ക്ക്|ക്കു|യ്ക്കു)?|/)?\s*(\d+(?:,\d+)*(?:\.\d+)?)\s*(?:രൂപ(?:യ്ക്ക്|ക്കു|യ്ക്കു)?|/-)?',
    caseSensitive: false,
  );

  static const Map<String, String> _malayalamDigits = {
    '൦': '0',
    '൧': '1',
    '൨': '2',
    '൩': '3',
    '൪': '4',
    '൫': '5',
    '൬': '6',
    '൭': '7',
    '൮': '8',
    '൯': '9',
  };

  static const Map<String, double> _numberWords = {
    // English
    'zero': 0,
    'half': 0.5,
    'one': 1,
    'two': 2,
    'three': 3,
    'four': 4,
    'five': 5,
    'six': 6,
    'seven': 7,
    'eight': 8,
    'nine': 9,
    'ten': 10,
    'eleven': 11,
    'twelve': 12,
    'thirteen': 13,
    'fourteen': 14,
    'fifteen': 15,
    'sixteen': 16,
    'seventeen': 17,
    'eighteen': 18,
    'nineteen': 19,
    'twenty': 20,
    'thirty': 30,
    'forty': 40,
    'fifty': 50,
    'sixty': 60,
    'seventy': 70,
    'eighty': 80,
    'ninety': 90,
    // Malayalam Unicode & common Manglish words
    'അര': 0.5,
    'ഒന്ന്': 1,
    'ഒരു': 1,
    'onnu': 1,
    'oru': 1,
    'ഒന്നര': 1.5,
    'രണ്ട്': 2,
    'രണ്ടു': 2,
    'randu': 2,
    'രണ്ടര': 2.5,
    'മൂന്ന്': 3,
    'മൂന്നു': 3,
    'moonnu': 3,
    'നാല്': 4,
    'നാലു': 4,
    'naalu': 4,
    'അഞ്ച്': 5,
    'അഞ്ചു': 5,
    'anchu': 5,
    'ആറ്': 6,
    'ആറു': 6,
    'aaru': 6,
    'ഏഴ്': 7,
    'ഏഴു': 7,
    'ezhu': 7,
    'എട്ട്': 8,
    'എട്ടു': 8,
    'ettu': 8,
    'ഒമ്പത്': 9,
    'ഒൻപത്': 9,
    'ombathu': 9,
    'പത്ത്': 10,
    'പത്തു': 10,
    'pathu': 10,
    'പതിനൊന്ന്': 11,
    'പന്ത്രണ്ട്': 12,
    'പതിമൂന്ന്': 13,
    'പതിനാല്': 14,
    'പതിനഞ്ച്': 15,
    'പതിനാറ്': 16,
    'പതിനേഴ്': 17,
    'പതിനെട്ട്': 18,
    'പത്തൊമ്പത്': 19,
    'ഇരുപത്': 20,
    'ഇരുപതു': 20,
    'irupathu': 20,
    'മുപ്പത്': 30,
    'മുപ്പതു': 30,
    'muppathu': 30,
    'നാല്പത്': 40,
    'നാപ്പത്': 40,
    'nalpathu': 40,
    'അമ്പത്': 50,
    'അൻപത്': 50,
    'ambathu': 50,
    'അറുപത്': 60,
    'എഴുപത്': 70,
    'എൺപത്': 80,
    'തൊണ്ണൂറ്': 90,
  };

  static const Map<String, double> _multipliers = {
    'hundred': 100,
    'thousand': 1000,
    'k': 1000,
    'lakh': 100000,
    'lakhs': 100000,
    'lac': 100000,
    'crore': 10000000,
    'നൂറ്': 100,
    'നൂറു': 100,
    'ഇരുന്നൂറ്': 200,
    'മുന്നൂറ്': 300,
    'നാനൂറ്': 400,
    'അഞ്ഞൂറ്': 500,
    'അറുനൂറ്': 600,
    'എഴുനൂറ്': 700,
    'എണ്ണൂറ്': 800,
    'തൊള്ളായിരം': 900,
    'ആയിരം': 1000,
    'ആയിരത്തി': 1000,
    'ലക്ഷം': 100000,
  };

  static const Map<String, String> _unitAliases = {
    'bag': 'BAG',
    'bags': 'BAG',
    'sack': 'BAG',
    'sacks': 'BAG',
    'ചാക്ക്': 'BAG',
    'ചാക്കുകൾ': 'BAG',
    'ചാക്കു': 'BAG',
    'ബാഗ്': 'BAG',
    'ബാഗുകൾ': 'BAG',
    'ബാഗു': 'BAG',
    'chaak': 'BAG',
    'chakk': 'BAG',
    'chack': 'BAG',
    'kg': 'KG',
    'kgs': 'KG',
    'kilo': 'KG',
    'kilogram': 'KG',
    'kilograms': 'KG',
    'കിലോ': 'KG',
    'കിലോഗ്രാം': 'KG',
    'grm': 'GRM',
    'gram': 'GRM',
    'grams': 'GRM',
    'ഗ്രാം': 'GRM',
    'ton': 'TON',
    'tons': 'TON',
    'tonne': 'TON',
    'tonnes': 'TON',
    'ടൺ': 'TON',
    'ടണ്': 'TON',
    'load': 'LOAD',
    'loads': 'LOAD',
    'tipper': 'LOAD',
    'ലോഡ്': 'LOAD',
    'ലോട്': 'LOAD',
    'ടിപ്പർ': 'LOAD',
    'cft': 'CFT',
    'cubic': 'CFT',
    'സിഎഫ്ടി': 'CFT',
    'sqft': 'SQFT',
    'sq.ft': 'SQFT',
    'സ്ക്വയർ': 'SQFT',
    'അടി': 'SQFT',
    'ltr': 'LTR',
    'liter': 'LTR',
    'liters': 'LTR',
    'litre': 'LTR',
    'litres': 'LTR',
    'ലിറ്റർ': 'LTR',
    'ലിറ്റര്': 'LTR',
    'm': 'MTR',
    'mtr': 'MTR',
    'meter': 'MTR',
    'meters': 'MTR',
    'metre': 'MTR',
    'metres': 'MTR',
    'മീറ്റർ': 'MTR',
    'മീറ്റര്': 'MTR',
    'rol': 'ROL',
    'roll': 'ROL',
    'rolls': 'ROL',
    'റോൾ': 'ROL',
    'pcs': 'Pieces',
    'pc': 'Pieces',
    'piece': 'Pieces',
    'pieces': 'Pieces',
    'പീസ്': 'Pieces',
    'nos': 'NOS',
    'no': 'NOS',
    'unit': 'NOS',
    'units': 'NOS',
    'എണ്ണം': 'NOS',
    'എണ്ണത്തിന്': 'NOS',
    'box': 'BOX',
    'boxes': 'BOX',
    'പെട്ടി': 'BOX',
    'ബോക്സ്': 'BOX',
  };

  static const Map<String, String> _materialTerms = {
    'സിമന്റ്': 'Cement',
    'സിമെന്റ്': 'Cement',
    'സിമൻറ്': 'Cement',
    'cement': 'Cement',
    'മണൽ': 'Sand',
    'മണല്': 'Sand',
    'sand': 'Sand',
    'എംസാൻഡ്': 'M-Sand',
    'എംസാൻറ്': 'M-Sand',
    'msand': 'M-Sand',
    'm-sand': 'M-Sand',
    'പിസാൻഡ്': 'P-Sand',
    'psand': 'P-Sand',
    'p-sand': 'P-Sand',
    'കമ്പി': 'Steel',
    'കമ്പികൾ': 'Steel',
    'സ്റ്റീൽ': 'Steel',
    'steel': 'Steel',
    'tmt': 'TMT Steel',
    'മെറ്റൽ': 'Aggregate',
    'മെറ്റല്': 'Aggregate',
    'ജല്ലി': 'Aggregate',
    'കല്ല്': 'Stone',
    'കല്ലുകൾ': 'Stone',
    'aggregate': 'Aggregate',
    'gravel': 'Gravel',
    'jelly': 'Aggregate',
    'ഇഷ്ടിക': 'Bricks',
    'കട്ട': 'Blocks',
    'ബ്രിക്സ്': 'Bricks',
    'brick': 'Bricks',
    'bricks': 'Bricks',
    'block': 'Hollow Blocks',
    'blocks': 'Hollow Blocks',
    'പെയിന്റ്': 'Paint',
    'പെയിൻറ്': 'Paint',
    'paint': 'Paint',
    'പുട്ടി': 'Putty',
    'putty': 'Putty',
    'പ്രൈമർ': 'Primer',
    'primer': 'Primer',
    'ടൈൽസ്': 'Tiles',
    'ടൈൽ': 'Tiles',
    'ടൈലുകൾ': 'Tiles',
    'tile': 'Tiles',
    'tiles': 'Tiles',
    'തടി': 'Timber',
    'മരം': 'Timber',
    'timber': 'Timber',
    'wood': 'Timber',
    'പ്ലൈവുഡ്': 'Plywood',
    'plywood': 'Plywood',
    'പൈപ്പ്': 'Pipe',
    'പൈപ്പുകൾ': 'Pipes',
    'pipe': 'Pipe',
    'pipes': 'Pipes',
    'വയർ': 'Wire',
    'കേബിൾ': 'Cable',
    'wire': 'Wire',
    'wires': 'Wires',
    'ഗ്ലാസ്': 'Glass',
    'glass': 'Glass',
    'അലുമിനിയം': 'Aluminium',
    'aluminium': 'Aluminium',
  };

  static const Set<String> _noiseWords = {
    'at',
    'rs',
    'rupees',
    'rupee',
    'inr',
    'per',
    'each',
    'rate',
    'price',
    'for',
    'bought',
    'purchased',
    'bill',
    'from',
    'to',
    'of',
    'with',
    'രൂപ',
    'രൂപയ്ക്ക്',
    'രൂപയ്ക്കു',
    'രൂപക്കു',
    'രൂപക്ക്',
    'വീതം',
    'വച്ച്',
    'വെച്ച്',
    'റേറ്റ്',
    'വില',
    'വാങ്ങി',
    'വാങ്ങിയത്',
    'മേടിച്ചു',
    'നിന്ന്',
    'നിന്നും',
    'ആയി',
  };

  static const Set<String> _totalMarkers = {
    'total',
    'amount',
    'ആകെ',
    'മൊത്തം',
    'മൊത്തത്തിൽ',
  };

  static const Set<String> _perUnitMarkers = {
    '@',
    'at',
    'per',
    'each',
    'rate',
    'വീതം',
    'വച്ച്',
    'വെച്ച്',
    'റേറ്റ്',
  };

  static const Set<String> _returnMarkers = {
    'return',
    'returned',
    'തിരിച്ചു',
    'തിരികെ',
    'റിട്ടേൺ',
  };

  static const Set<String> _freightKeywords = {
    'freight',
    'transport',
    'delivery',
    'വണ്ടിക്കൂലി',
    'വണ്ടി',
    'വാടക',
    'ട്രാൻസ്പോർട്ട്',
  };

  static const Set<String> _loadingKeywords = {
    'loading',
    'unloading',
    'ലോഡിംഗ്',
    'കയറ്റിറക്ക്',
    'കയറ്റുകൂലി',
    'ഇറക്കുകൂലി',
  };

  /// Detects whether [transcript] uses English, Malayalam, or both.
  static DetectedTranscriptLanguage detectLanguage(String transcript) {
    final hasMl = _malayalamScript.hasMatch(transcript);
    final hasEn = _latinScript.hasMatch(transcript);
    if (hasMl && hasEn) return DetectedTranscriptLanguage.mixed;
    if (hasMl) return DetectedTranscriptLanguage.malayalam;
    if (hasEn) return DetectedTranscriptLanguage.english;
    return DetectedTranscriptLanguage.unknown;
  }

  /// Parses [transcript] into structured bill fields and lines.
  static ParsedVoiceBill parse(
    String transcript, {
    List<VendorOption> vendors = const [],
    DateTime? today,
  }) {
    final raw = transcript.trim();
    final detectedLanguage = detectLanguage(raw);
    if (raw.isEmpty) {
      return ParsedVoiceBill(
        detectedLanguage: detectedLanguage,
        lines: const [],
        freight: Decimal.zero,
        loading: Decimal.zero,
      );
    }

    final normalized = _normalizeNumeralsAndWords(raw);
    final now = DateOnly.from(today ?? DateTime.now());
    final billDate = _extractDate(normalized, now);
    final billNumber = _extractBillNumber(normalized);
    final vendor = _extractVendor(raw, normalized, vendors);

    var working = _stripGlobalMetadata(normalized, billNumber: billNumber);
    if (vendor.matchedPattern != null) {
      working = working.replaceFirst(vendor.matchedPattern!, ' ');
    }

    final clauses = _splitClauses(working);
    final lines = <BillLineInput>[];
    var freight = Decimal.zero;
    var loading = Decimal.zero;

    for (final clause in clauses) {
      final lower = clause.toLowerCase();
      final numbers = _extractNumbers(clause);

      if (_containsAnyWord(lower, _freightKeywords) && numbers.isNotEmpty) {
        freight += numbers.last;
        continue;
      }
      if (_containsAnyWord(lower, _loadingKeywords) && numbers.isNotEmpty) {
        loading += numbers.last;
        continue;
      }

      final line = _parseLineClause(clause, numbers);
      if (line != null) lines.add(line);
    }

    return ParsedVoiceBill(
      detectedLanguage: detectedLanguage,
      vendorId: vendor.vendorId,
      vendorName: vendor.vendorName,
      billNumber: billNumber,
      billDate: billDate,
      freight: MaterialBillCalculator.roundMoney(freight),
      loading: MaterialBillCalculator.roundMoney(loading),
      lines: lines,
      notes: raw,
    );
  }

  static String _normalizeNumeralsAndWords(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      final ch = String.fromCharCode(rune);
      buffer.write(_malayalamDigits[ch] ?? ch);
    }
    var text = buffer.toString();

    // Common compound phrase normalization in Malayalam / Manglish.
    text = text
        .replaceAll(RegExp(r'എം\.?\s*സാൻഡ്|എം\.?\s*സാൻറ്'), 'എംസാൻഡ്')
        .replaceAll(RegExp(r'പി\.?\s*സാൻഡ്|പി\.?\s*സാൻറ്'), 'പിസാൻഡ്')
        .replaceAll(RegExp(r'm\.?\s*sand', caseSensitive: false), 'msand')
        .replaceAll(RegExp(r'p\.?\s*sand', caseSensitive: false), 'psand')
        .replaceAll(
          RegExp(r'ഹോളോ\s+ബ്രിക്സ്|hollow\s+blocks?', caseSensitive: false),
          'blocks',
        )
        .replaceAll(
          RegExp(r'ക്യുബിക്\s+അടി|cubic\s+feet', caseSensitive: false),
          'cft',
        )
        .replaceAll(
          RegExp(r'സ്ക്വയർ\s+ഫീറ്റ്|square\s+feet', caseSensitive: false),
          'sqft',
        );

    return _replaceNumberWordsWithDigits(text);
  }

  static String _replaceNumberWordsWithDigits(String text) {
    final tokens = text.split(RegExp(r'\s+'));
    final out = <String>[];
    var i = 0;
    while (i < tokens.length) {
      final cleaned = _trimToken(tokens[i]).toLowerCase();
      final startsNumber =
          _numberWords.containsKey(cleaned) ||
          _multipliers.containsKey(cleaned);
      if (!startsNumber) {
        out.add(tokens[i]);
        i++;
        continue;
      }

      double total = 0;
      double current = 0;
      var consumed = false;
      var j = i;
      while (j < tokens.length) {
        final w = _trimToken(tokens[j]).toLowerCase();
        if (w == 'and' && consumed) {
          j++;
          continue;
        }
        if (_numberWords.containsKey(w)) {
          current += _numberWords[w]!;
          consumed = true;
          j++;
        } else if (_multipliers.containsKey(w)) {
          final m = _multipliers[w]!;
          if (m >= 100 &&
              m < 1000 &&
              w != 'hundred' &&
              w != 'നൂറ്' &&
              w != 'നൂറു') {
            current += m;
          } else if (m == 100) {
            current = (current == 0 ? 1 : current) * m;
          } else {
            total += (current == 0 ? 1 : current) * m;
            current = 0;
          }
          consumed = true;
          j++;
        } else {
          break;
        }
      }
      if (consumed) {
        final value = total + current;
        final formatted = value == value.roundToDouble()
            ? value.toInt().toString()
            : value.toString();
        out.add(formatted);
        i = j;
      } else {
        out.add(tokens[i]);
        i++;
      }
    }
    return out.join(' ');
  }

  static String _trimToken(String token) => token.replaceAll(
    RegExp(r'''^[,.;:!?"'()\[\]]+|[,.;:!?"'()\[\]]+$'''),
    '',
  );

  static DateTime? _extractDate(String text, DateTime today) {
    final lower = text.toLowerCase();
    if (lower.contains('day before yesterday') ||
        lower.contains('മിനിഞ്ഞാന്ന്')) {
      return today.subtract(const Duration(days: 2));
    }
    if (lower.contains('yesterday') || lower.contains('ഇന്നലെ')) {
      return today.subtract(const Duration(days: 1));
    }
    if (lower.contains('today') ||
        lower.contains('ഇന്ന്') ||
        lower.contains('ഇന്നു')) {
      return today;
    }

    final match = RegExp(
      r'\b(\d{1,2})[/\-.](\d{1,2})(?:[/\-.](\d{2,4}))?\b',
    ).firstMatch(lower);
    if (match != null) {
      final day = int.tryParse(match.group(1)!);
      final month = int.tryParse(match.group(2)!);
      var year = match.group(3) == null
          ? today.year
          : int.tryParse(match.group(3)!) ?? today.year;
      if (year < 100) year += 2000;
      if (day != null &&
          month != null &&
          month >= 1 &&
          month <= 12 &&
          day >= 1 &&
          day <= 31) {
        final candidate = DateTime.utc(year, month, day);
        if (candidate.month == month && candidate.day == day) {
          return candidate;
        }
      }
    }
    return null;
  }

  static String? _extractBillNumber(String text) {
    final patterns = [
      RegExp(
        r'(?:bill\s*(?:no\.?|number|#)|invoice\s*(?:no\.?|number|#)|ബിൽ\s*(?:നമ്പർ|നമ്പര്|no\.?)?)\s*[:#-]?\s*([A-Za-z0-9/-]+)',
        caseSensitive: false,
      ),
    ];
    for (final p in patterns) {
      final m = p.firstMatch(text);
      if (m != null) {
        final value = m.group(1)?.trim();
        if (value != null && value.isNotEmpty) return value;
      }
    }
    return null;
  }

  static ({String? vendorId, String? vendorName, RegExp? matchedPattern})
  _extractVendor(
    String raw,
    String normalized,
    List<VendorOption> vendors,
  ) {
    final lowerRaw = raw.toLowerCase();
    // 1. Direct match against known active/existing vendors (longest name first).
    final sortedVendors = [...vendors]
      ..sort((a, b) => b.name.length.compareTo(a.name.length));
    for (final v in sortedVendors) {
      final nameLower = v.name.toLowerCase();
      if (nameLower.isNotEmpty && lowerRaw.contains(nameLower)) {
        return (
          vendorId: v.id,
          vendorName: v.name,
          matchedPattern: RegExp(
            '(?:from|vendor)?\\s*${RegExp.escape(v.name)}(?:ൽ\\s*നിന്ന്|ൽ\\s*നിന്നും|\\s*നിന്ന്|\\s*നിന്നും)?',
            caseSensitive: false,
          ),
        );
      }
    }
    for (final v in sortedVendors) {
      final parts = v.name
          .toLowerCase()
          .split(RegExp(r'\s+'))
          .where((p) => p.length >= 4);
      for (final part in parts) {
        if (lowerRaw.contains(part)) {
          return (
            vendorId: v.id,
            vendorName: v.name,
            matchedPattern: RegExp(
              '(?:from|vendor)?\\s*${RegExp.escape(part)}(?:ൽ\\s*നിന്ന്|ൽ\\s*നിന്നും|\\s*നിന്ന്|\\s*നിന്നും)?',
              caseSensitive: false,
            ),
          );
        }
      }
    }

    // 2. Spoken vendor hint without exact vendor directory match.
    final enFrom = RegExp(
      r'\b(?:from|vendor)\s+([A-Za-z0-9][A-Za-z0-9\s&.\-]{1,40}?)(?=$|,|;|\band\b|\bfor\b|\bat\b|\bon\b)',
      caseSensitive: false,
    ).firstMatch(normalized);
    if (enFrom != null) {
      final name = enFrom.group(1)?.trim();
      if (name != null && name.isNotEmpty && !_isLikelyMaterialWord(name)) {
        return (
          vendorId: null,
          vendorName: name,
          matchedPattern: RegExp(
            RegExp.escape(enFrom.group(0)!),
            caseSensitive: false,
          ),
        );
      }
    }

    final mlFrom = RegExp(
      r'(?:^|[,;\n]|\d+\s*(?:രൂപ(?:യ്ക്ക്|ക്കു|യ്ക്കു)?)?\s+)([\u0D00-\u0D7F\u200C\u200DA-Za-z.\-]+(?:\s+[\u0D00-\u0D7F\u200C\u200DA-Za-z.\-]+){0,2})\s+(?:നിന്ന്|നിന്നും)',
    ).firstMatch(normalized);
    if (mlFrom != null) {
      final name = mlFrom.group(1)?.trim();
      if (name != null && name.isNotEmpty && !_isLikelyMaterialWord(name)) {
        return (
          vendorId: null,
          vendorName: name,
          matchedPattern: RegExp(
            '${RegExp.escape(name)}\\s*(?:നിന്ന്|നിന്നും)',
          ),
        );
      }
    }

    return (vendorId: null, vendorName: null, matchedPattern: null);
  }

  static bool _isLikelyMaterialWord(String phrase) {
    for (final token in phrase.toLowerCase().split(RegExp(r'\s+'))) {
      if (_materialTerms.containsKey(token)) return true;
    }
    return false;
  }

  static String _stripGlobalMetadata(String text, {String? billNumber}) {
    var out = text;
    if (billNumber != null) {
      out = out.replaceAll(
        RegExp(
          '(?:bill\\s*(?:no\\.?|number|#)|invoice\\s*(?:no\\.?|number|#)|ബിൽ\\s*(?:നമ്പർ|നമ്പര്|no\\.?)?)\\s*[:#-]?\\s*${RegExp.escape(billNumber)}',
          caseSensitive: false,
        ),
        ' ',
      );
    }
    return out
        .replaceAll(
          RegExp(
            r'\b(day before yesterday|yesterday|today)\b|മിനിഞ്ഞാന്ന്|ഇന്നലെ|ഇന്ന്|ഇന്നു',
            caseSensitive: false,
          ),
          ' ',
        )
        .replaceAll(RegExp(r'\b\d{1,2}[/\-.]\d{1,2}(?:[/\-.]\d{2,4})?\b'), ' ');
  }

  static List<String> _splitClauses(String text) {
    final normalizedSeps = text
        .replaceAll(
          RegExp(r'\b(?:and\s+also|and|also)\b', caseSensitive: false),
          '\n',
        )
        .replaceAll(RegExp('പിന്നെ|കൂടാതെ|അതും|വേറെ'), '\n');
    return [
      for (final part in normalizedSeps.split(RegExp(r'[\n,;]+')))
        if (part.trim().isNotEmpty) part.trim(),
    ];
  }

  static List<Decimal> _extractNumbers(String clause) {
    final results = <Decimal>[];
    for (final m in _numberToken.allMatches(clause)) {
      final raw = m.group(1)?.replaceAll(',', '');
      if (raw == null) continue;
      final parsed = Decimal.tryParse(raw);
      if (parsed != null && parsed >= Decimal.zero) {
        results.add(parsed);
      }
    }
    return results;
  }

  static bool _containsAnyWord(String lower, Set<String> words) {
    for (final word in words) {
      if (lower.contains(word)) return true;
    }
    return false;
  }

  static BillLineInput? _parseLineClause(String clause, List<Decimal> numbers) {
    if (numbers.isEmpty) return null;

    final rawTokens = clause.split(RegExp(r'\s+')).where((t) => t.isNotEmpty);
    var unit = 'NOS';
    var hasTotalMarker = false;
    var hasPerUnitMarker = false;
    var isReturn = false;
    final itemParts = <String>[];

    for (final rawToken in rawTokens) {
      final token = _trimToken(rawToken);
      if (token.isEmpty) continue;
      final lower = token.toLowerCase();

      if (_returnMarkers.contains(lower)) {
        isReturn = true;
        continue;
      }
      if (_totalMarkers.contains(lower)) {
        hasTotalMarker = true;
        continue;
      }
      if (_perUnitMarkers.contains(lower)) {
        hasPerUnitMarker = true;
        continue;
      }
      if (_numberToken.hasMatch(token) &&
          RegExp(r'^[\d,./₹]+$').hasMatch(
            token.replaceAll(RegExp(r'രൂപ.*|rs\.?', caseSensitive: false), ''),
          )) {
        continue;
      }
      if (_unitAliases.containsKey(lower)) {
        unit = _unitAliases[lower]!;
        continue;
      }
      if (_noiseWords.contains(lower)) {
        continue;
      }

      final mapped = _materialTerms[lower];
      if (mapped != null) {
        final alreadyCovered = itemParts.any(
          (p) => p.toLowerCase().contains(mapped.toLowerCase()),
        );
        if (!alreadyCovered) itemParts.add(mapped);
      } else {
        itemParts.add(token);
      }
    }

    final itemName = itemParts.join(' ').trim();
    if (itemName.isEmpty) return null;

    late final Decimal qty;
    late final Decimal rate;

    if (numbers.length == 1) {
      qty = Decimal.one;
      rate = MaterialBillCalculator.roundMoney(numbers.first);
    } else {
      qty = numbers.first;
      final second = numbers[1];
      if (hasTotalMarker && !hasPerUnitMarker && qty > Decimal.zero) {
        final divided = second / qty;
        rate = MaterialBillCalculator.roundMoney(
          divided.toDecimal(scaleOnInfinitePrecision: 4),
        );
      } else {
        rate = MaterialBillCalculator.roundMoney(second);
      }
    }

    if (qty <= Decimal.zero) return null;

    return BillLineInput(
      itemName: itemName,
      quantity: qty,
      unit: unit,
      rate: rate,
      isReturn: isReturn,
    );
  }
}
