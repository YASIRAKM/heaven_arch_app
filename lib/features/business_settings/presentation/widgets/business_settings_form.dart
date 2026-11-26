import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings_draft.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/week_day.dart';
import 'package:heavens_architecture/features/business_settings/presentation/business_settings_labels.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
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

class _BusinessSettingsFormState extends State<BusinessSettingsForm> {
  final _formKey = GlobalKey<FormState>();
  late final Map<String, TextEditingController> _text;
  late WeekDay _weekStartsOn;

  @override
  void initState() {
    super.initState();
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
  }) => _SettingField(
    controller: _text[field]!,
    label: label,
    helper: helper,
    error: widget.fieldErrors[field],
    enabled: !widget.isSubmitting,
    keyboard: keyboard,
    autofill: autofill,
    isDecimal: isDecimal,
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
          ),
          _field(
            'address',
            'Address',
            autofill: const [AutofillHints.fullStreetAddress],
          ),
          _field(
            'phone',
            'Phone',
            keyboard: TextInputType.phone,
            autofill: const [AutofillHints.telephoneNumber],
          ),
          _field(
            'email',
            'Email',
            keyboard: TextInputType.emailAddress,
            autofill: const [AutofillHints.email],
          ),
          _field(
            'currency',
            'Currency',
            helper: 'Three-letter code, such as INR',
          ),
          _field(
            'timeZoneId',
            'Time zone',
            helper: 'Time zone id, such as Asia/Kolkata',
          ),
          DropdownButtonFormField<WeekDay>(
            initialValue: _weekStartsOn == WeekDay.unknown
                ? null
                : _weekStartsOn,
            decoration: InputDecoration(
              labelText: 'Week starts on',
              errorText: widget.fieldErrors['weekStartsOn'],
            ),
            items: [
              for (final day in WeekDay.values)
                if (day != WeekDay.unknown)
                  DropdownMenuItem(value: day, child: Text(day.label)),
            ],
            onChanged: widget.isSubmitting
                ? null
                : (day) => setState(() => _weekStartsOn = day ?? _weekStartsOn),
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
          ),
          _field(
            'leaveUnits',
            'Leave counts as',
            helper: '0 to 1 day',
            isDecimal: true,
          ),
          _field(
            'monthlyToDailyDivisor',
            'Days per month for daily wage',
            helper: 'Monthly pay is divided by this (1 to 31)',
            isDecimal: true,
          ),
          _field(
            'quotationNumberPrefix',
            'Quotation number prefix',
            helper: 'Letters and digits, up to 10',
          ),
          _field(
            'settlementNumberPrefix',
            'Settlement number prefix',
            helper: 'Letters and digits, up to 10',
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
  });

  final TextEditingController controller;
  final String label;
  final String? helper;
  final String? error;
  final bool enabled;
  final bool isDecimal;
  final TextInputType? keyboard;
  final List<String>? autofill;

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
      validator: isDecimal
          ? (value) => Decimal.tryParse(value?.trim() ?? '') == null
                ? 'Enter a number.'
                : null
          : null,
    );
  }
}
