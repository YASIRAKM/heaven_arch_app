import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_line_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_draft.dart';

/// The editable content of a saved Draft, to open it in the builder.
extension QuotationToDraft on Quotation {
  QuotationDraft toDraft() => QuotationDraft(
    kind: kind,
    title: title,
    quotationDate: quotationDate,
    validUntil: validUntil,
    notes: notes,
    phases: [
      for (final phase in phases)
        QuotationPhaseDraft(
          name: phase.name,
          kind: phase.kind,
          sortOrder: phase.sortOrder,
          lines: [
            for (final line in phase.lines)
              QuotationLineDraft(
                itemNo: line.itemNo,
                description: line.description,
                laborAmount: line.laborAmount,
                materialAmount: line.materialAmount,
                sortOrder: line.sortOrder,
              ),
          ],
        ),
    ],
  );
}
