import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';
import 'package:heavens_architecture/features/materials/presentation/models/bill_editor_values.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/bill_editor_fields.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Text controllers of the bill header and charges. Owned and disposed by
/// the editor's state.
final class BillHeaderControllers {
  BillHeaderControllers.from(BillEditorValues values)
    : billNumber = TextEditingController(text: values.billNumber ?? ''),
      category = TextEditingController(text: values.category ?? ''),
      siteReference = TextEditingController(text: values.siteReference ?? ''),
      freight = TextEditingController(text: _number(values.freight)),
      loading = TextEditingController(text: _number(values.loading)),
      otherCharges = TextEditingController(text: _number(values.otherCharges)),
      otherAdjustment = TextEditingController(
        text: _number(values.otherAdjustment),
      ),
      rounding = TextEditingController(text: _number(values.rounding)),
      notes = TextEditingController(text: values.notes ?? ''),
      billDateText = TextEditingController(
        text: values.billDate == null ? '' : formatDate(values.billDate!),
      );

  /// Normalized server field keys shown on a header or charges field.
  static const fieldKeys = {
    'vendorid',
    'projectid',
    'billnumber',
    'billdate',
    'date',
    'category',
    'sitereference',
    'freight',
    'loading',
    'othercharges',
    'otheradjustment',
    'rounding',
    'notes',
  };

  final TextEditingController billNumber;
  final TextEditingController category;
  final TextEditingController siteReference;
  final TextEditingController freight;
  final TextEditingController loading;
  final TextEditingController otherCharges;
  final TextEditingController otherAdjustment;
  final TextEditingController rounding;
  final TextEditingController notes;

  /// Display text of the picked bill date.
  final TextEditingController billDateText;

  static String _number(Object value) {
    final text = value.toString();
    return text == '0' ? '' : text;
  }

  void dispose() {
    for (final c in [
      billNumber,
      category,
      siteReference,
      freight,
      loading,
      otherCharges,
      otherAdjustment,
      rounding,
      notes,
      billDateText,
    ]) {
      c.dispose();
    }
  }
}

/// Lays children two across when there is room, one per row otherwise.
class _FieldGrid extends StatelessWidget {
  const _FieldGrid({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final compact = context.screenSizeClass == ScreenSize.compact;
    final minColumn = MediaQuery.textScalerOf(context).scale(220);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final two = !compact && width >= minColumn * 2 + 13;
        return Wrap(
          spacing: 13,
          runSpacing: 14,
          children: [
            for (final child in children)
              SizedBox(width: two ? (width - 13) / 2 : width, child: child),
          ],
        );
      },
    );
  }
}

/// Vendor, bill number, date, project, category and site reference.
class BillEditorHeaderFields extends StatelessWidget {
  const BillEditorHeaderFields({
    required this.controllers,
    required this.vendors,
    required this.projects,
    required this.vendorId,
    required this.projectId,
    required this.billDate,
    required this.requireIdentity,
    required this.requireProject,
    required this.showSiteReference,
    required this.enabled,
    required this.errorFor,
    required this.onVendorChanged,
    required this.onProjectChanged,
    required this.onPickDate,
    required this.onChanged,
    super.key,
  });

  final BillHeaderControllers controllers;
  final List<VendorOption> vendors;
  final List<ProjectOption> projects;
  final String? vendorId;
  final String? projectId;
  final DateTime? billDate;

  /// Vendor, bill number and date are required on a bill.
  final bool requireIdentity;

  /// The role may not save a record with no project, so "No project" is
  /// not offered and a project must be chosen.
  final bool requireProject;
  final bool showSiteReference;
  final bool enabled;
  final String? Function(String key) errorFor;
  final ValueChanged<String?> onVendorChanged;
  final ValueChanged<String?> onProjectChanged;
  final VoidCallback onPickDate;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final knownVendor = vendors.any((v) => v.id == vendorId);
    final knownProject = projects.any((p) => p.id == projectId);
    return _FieldGrid(
      children: [
        DropdownButtonFormField<String>(
          key: const ValueKey('field-vendorId'),
          initialValue: knownVendor ? vendorId : null,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: requireIdentity ? 'Vendor *' : 'Vendor',
            errorText: errorFor('vendorid'),
          ),
          items: [
            for (final vendor in vendors)
              DropdownMenuItem(
                value: vendor.id,
                child: Text(vendor.name, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: enabled ? onVendorChanged : null,
          validator: (value) => requireIdentity && value == null
              ? RecordFormValidators.requiredMessage
              : null,
        ),
        LabeledTextField(
          label: 'Bill / estimate no.',
          controller: controllers.billNumber,
          isRequired: requireIdentity,
          enabled: enabled,
          textInputAction: TextInputAction.next,
          errorText: errorFor('billnumber'),
          onChanged: (_) => onChanged('billnumber'),
          validator: (v) =>
              (requireIdentity ? BillEditorRules.required(v) : null) ??
              BillEditorRules.maxLength(v, BillEditorRules.billNumberMax),
        ),
        LabeledTextField(
          key: const ValueKey('field-billDate'),
          label: 'Bill date',
          controller: controllers.billDateText,
          isRequired: requireIdentity,
          readOnly: true,
          enabled: enabled,
          onTap: onPickDate,
          errorText: errorFor('billdate') ?? errorFor('date'),
          suffixIcon: const Icon(LucideIcons.calendarDays, size: 16),
          validator: (_) => requireIdentity && billDate == null
              ? RecordFormValidators.requiredMessage
              : null,
        ),
        DropdownButtonFormField<String?>(
          key: const ValueKey('field-projectId'),
          initialValue: knownProject ? projectId : null,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: requireProject ? 'Project *' : 'Project',
            helperText: requireProject
                ? 'Required. Choose one of your assigned projects.'
                : 'Optional. A bill posts to a project only if set.',
            errorText: errorFor('projectid'),
          ),
          items: [
            if (!requireProject)
              const DropdownMenuItem<String?>(child: Text('No project')),
            for (final project in projects)
              DropdownMenuItem<String?>(
                value: project.id,
                child: Text(
                  '${project.name} · ${project.clientName}',
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: enabled ? onProjectChanged : null,
          validator: (value) => requireProject && value == null
              ? RecordFormValidators.requiredMessage
              : null,
        ),
        LabeledTextField(
          label: 'Category',
          controller: controllers.category,
          enabled: enabled,
          textInputAction: TextInputAction.next,
          errorText: errorFor('category'),
          onChanged: (_) => onChanged('category'),
          validator: (v) =>
              BillEditorRules.maxLength(v, BillEditorRules.categoryMax),
        ),
        if (showSiteReference)
          LabeledTextField(
            label: 'Site reference',
            controller: controllers.siteReference,
            enabled: enabled,
            textInputAction: TextInputAction.next,
            errorText: errorFor('sitereference'),
            onChanged: (_) => onChanged('sitereference'),
            validator: (v) =>
                BillEditorRules.maxLength(v, BillEditorRules.siteReferenceMax),
          ),
      ],
    );
  }
}

/// Freight, loading, other charges, signed adjustment, rounding and notes.
class BillChargesFields extends StatelessWidget {
  const BillChargesFields({
    required this.controllers,
    required this.enabled,
    required this.errorFor,
    required this.onChanged,
    super.key,
  });

  final BillHeaderControllers controllers;
  final bool enabled;
  final String? Function(String key) errorFor;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    LabeledTextField money(
      String label,
      TextEditingController controller,
      String key, {
      bool signed = false,
      String? helper,
      FormFieldValidator<String>? validator,
    }) => LabeledTextField(
      label: label,
      controller: controller,
      enabled: enabled,
      suffixText: '₹',
      helperText: helper,
      hintText: '0',
      keyboardType: TextInputType.numberWithOptions(
        decimal: true,
        signed: signed,
      ),
      textInputAction: TextInputAction.next,
      inputFormatters: [
        BillEditorRules.numberFormatter(scale: 2, signed: signed),
      ],
      errorText: errorFor(key),
      onChanged: (_) => onChanged(key),
      validator: validator ?? BillEditorRules.nonNegative,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        _FieldGrid(
          children: [
            money('Freight', controllers.freight, 'freight'),
            money('Loading', controllers.loading, 'loading'),
            money('Other charges', controllers.otherCharges, 'othercharges'),
            money(
              'Other adjustment',
              controllers.otherAdjustment,
              'otheradjustment',
              signed: true,
              helper: 'Signed: use a minus for a deduction.',
              validator: BillEditorRules.anyNumber,
            ),
            money(
              'Rounding',
              controllers.rounding,
              'rounding',
              signed: true,
              helper: 'Between −100 and 100.',
              validator: BillEditorRules.rounding,
            ),
          ],
        ),
        LabeledTextField(
          label: 'Notes',
          controller: controllers.notes,
          enabled: enabled,
          minLines: 2,
          maxLines: 5,
          errorText: errorFor('notes'),
          onChanged: (_) => onChanged('notes'),
          validator: (v) =>
              BillEditorRules.maxLength(v, BillEditorRules.notesMax),
        ),
      ],
    );
  }
}
