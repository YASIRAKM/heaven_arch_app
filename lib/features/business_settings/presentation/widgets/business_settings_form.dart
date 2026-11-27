import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/business_settings/domain/business_settings_rules.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings_draft.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/week_day.dart';
import 'package:heavens_architecture/features/business_settings/presentation/business_settings_labels.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/server_field_errors.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

/// Edits every field of `PUT /business`. Keeps the typed values after a
/// failed save and shows server field errors on the matching input.
class BusinessSettingsForm extends StatefulWidget {
  const BusinessSettingsForm({
    required this.initial,
    required this.isSubmitting,
    required this.onSubmit,
    required this.onCancel,
    this.errorMessage,
    this.fieldErrors = const {},
    super.key,
  });

  final BusinessSettingsDraft initial;
  final bool isSubmitting;
  final String? errorMessage;

  /// First message per API field name (`halfDayUnits`).
  final Map<String, String> fieldErrors;
  final ValueChanged<BusinessSettingsDraft> onSubmit;
  final VoidCallback onCancel;

  @override
  State<BusinessSettingsForm> createState() => _BusinessSettingsFormState();
}

class _BusinessSettingsFormState extends State<BusinessSettingsForm>
    with ServerFieldErrors {
  final _formKey = GlobalKey<FormState>();
  late final Map<String, TextEditingController> _text;
  late WeekDay _weekStartsOn;

  @override
  void initState() {
    super.initState();
    initFieldErrors(widget.fieldErrors);
    final d = widget.initial;
    _text = {
      'name': TextEditingController(text: d.name),
      'currency': TextEditingController(text: d.currency),
      'timeZoneId': TextEditingController(text: d.timeZoneId),
      'address': TextEditingController(text: d.address ?? ''),
      'phone': TextEditingController(text: d.phone ?? ''),
      'email': TextEditingController(text: d.email ?? ''),
      'halfDayUnits': TextEditingController(text: decimalText(d.halfDayUnits)),
      'leaveUnits': TextEditingController(text: decimalText(d.leaveUnits)),
      'monthlyToDailyDivisor': TextEditingController(
        text: decimalText(d.monthlyToDailyDivisor),
      ),
      'quotationNumberPrefix': TextEditingController(
        text: d.quotationNumberPrefix,
      ),
      'settlementNumberPrefix': TextEditingController(
        text: d.settlementNumberPrefix,
      ),
    };
    _weekStartsOn = d.weekStartsOn;
  }

  @override
  void didUpdateWidget(BusinessSettingsForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    syncFieldErrors(
      previous: oldWidget.fieldErrors,
      current: widget.fieldErrors,
      submitFinished: oldWidget.isSubmitting && !widget.isSubmitting,
    );
  }

  @override
  void dispose() {
    for (final controller in _text.values) {
      controller.dispose();
    }
    super.dispose();
  }

  String _value(String field) => _text[field]!.text;

  Decimal _decimal(String field) => Decimal.parse(_value(field).trim());

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.onSubmit(
      BusinessSettingsDraft(
        name: _value('name'),
        currency: _value('currency'),
        timeZoneId: _value('timeZoneId'),
        address: _value('address'),
        phone: _value('phone'),
        email: _value('email'),
        weekStartsOn: _weekStartsOn,
        halfDayUnits: _decimal('halfDayUnits'),
        leaveUnits: _decimal('leaveUnits'),
        monthlyToDailyDivisor: _decimal('monthlyToDailyDivisor'),
        quotationNumberPrefix: _value('quotationNumberPrefix'),
        settlementNumberPrefix: _value('settlementNumberPrefix'),
      ),
    );
  }

  _SettingField _field(
    String field,
    String label, {
    String? helper,
    TextInputType? keyboard,
    List<String>? autofill,
    bool isDecimal = false,
    FormFieldValidator<String>? validator,
  }) => _SettingField(
    controller: _text[field]!,
    label: label,
    helper: helper,
    error: fieldError(field),
    enabled: !widget.isSubmitting,
    keyboard: keyboard,
    autofill: autofill,
    isDecimal: isDecimal,
    onChanged: (_) => clearFieldError(field),
    validator: validator,
  );

  @override
  Widget build(BuildContext context) {
    final error = widget.errorMessage;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          if (error != null) Callout(tone: CalloutTone.danger, message: error),
          _field(
            'name',
            'Business name',
            autofill: const [AutofillHints.organizationName],
            validator: BusinessSettingsRules.validateName,
          ),
          _field(
            'address',
            'Address',
            autofill: const [AutofillHints.fullStreetAddress],
            validator: BusinessSettingsRules.validateAddress,
          ),
          _field(
            'phone',
            'Phone',
            keyboard: TextInputType.phone,
            autofill: const [AutofillHints.telephoneNumber],
            validator: BusinessSettingsRules.validatePhone,
          ),
          _field(
            'email',
            'Email',
            keyboard: TextInputType.emailAddress,
            autofill: const [AutofillHints.email],
            validator: BusinessSettingsRules.validateOptionalEmail,
          ),
          _field(
            'currency',
            'Currency',
            helper: 'Three-letter code, such as INR',
            validator: BusinessSettingsRules.validateCurrency,
          ),
          _field(
            'timeZoneId',
            'Time zone',
            helper: 'Time zone id, such as Asia/Kolkata',
            validator: BusinessSettingsRules.validateTimeZoneId,
          ),
          DropdownButtonFormField<WeekDay>(
            initialValue: _weekStartsOn == WeekDay.unknown
                ? null
                : _weekStartsOn,
            // Without isExpanded a long day name overflows at 320 px and 2x text.
            isExpanded: true,
            decoration: InputDecoration(
              labelText: 'Week starts on',
              errorText: fieldError('weekStartsOn'),
            ),
            items: [
              for (final day in WeekDay.values)
                if (day != WeekDay.unknown)
                  DropdownMenuItem(
                    value: day,
                    child: Text(day.label, overflow: TextOverflow.ellipsis),
                  ),
            ],
            onChanged: widget.isSubmitting
                ? null
                : (day) {
                    clearFieldError('weekStartsOn');
                    setState(() => _weekStartsOn = day ?? _weekStartsOn);
                  },
            validator: (day) => day == null ? 'Choose a day.' : null,
          ),
          const Callout(
            tone: CalloutTone.warning,
            message:
                'The server uses the next three values when it calculates '
                'attendance units and daily wages for payroll.',
          ),
          _field(
            'halfDayUnits',
            'Half day counts as',
            helper: '0 to 1 day',
            isDecimal: true,
            validator: BusinessSettingsRules.validateUnitFraction,
          ),
          _field(
            'leaveUnits',
            'Leave counts as',
            helper: '0 to 1 day',
            isDecimal: true,
            validator: BusinessSettingsRules.validateUnitFraction,
          ),
          _field(
            'monthlyToDailyDivisor',
            'Days per month for daily wage',
            helper: 'Monthly pay is divided by this (1 to 31)',
            isDecimal: true,
            validator: BusinessSettingsRules.validateMonthlyDivisor,
          ),
          _field(
            'quotationNumberPrefix',
            'Quotation number prefix',
            helper: 'Letters and digits, up to 10',
            validator: BusinessSettingsRules.validateNumberPrefix,
          ),
          _field(
            'settlementNumberPrefix',
            'Settlement number prefix',
            helper: 'Letters and digits, up to 10',
            validator: BusinessSettingsRules.validateNumberPrefix,
          ),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 9,
            runSpacing: 9,
            children: [
              TextButton(
                onPressed: widget.isSubmitting ? null : widget.onCancel,
                child: const Text('Cancel'),
              ),
              SubmitButton(
                label: 'Save settings',
                isSubmitting: widget.isSubmitting,
                onPressed: _submit,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingField extends StatelessWidget {
  const _SettingField({
    required this.controller,
    required this.label,
    required this.enabled,
    required this.isDecimal,
    this.helper,
    this.error,
    this.keyboard,
    this.autofill,
    this.onChanged,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final String? helper;
  final String? error;
  final bool enabled;
  final bool isDecimal;
  final TextInputType? keyboard;
  final List<String>? autofill;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: isDecimal
          ? const TextInputType.numberWithOptions(decimal: true)
          : keyboard,
      autofillHints: autofill,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: label,
        helperText: helper,
        helperMaxLines: 3,
        errorText: error,
        errorMaxLines: 3,
      ),
      onChanged: onChanged,
      validator:
          validator ??
          (isDecimal
              ? (value) => Decimal.tryParse(value?.trim() ?? '') == null
                    ? 'Enter a number.'
                    : null
              : null),
    );
  }
}
