import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/voice_speech_service.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/materials/domain/calculations/material_bill_calculator.dart';
import 'package:heavens_architecture/features/materials/domain/calculations/voice_bill_parser.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// What the voice capture form returns (along with the live parsed bill draft).
@immutable
final class VoiceCaptureValues {
  const VoiceCaptureValues({
    required this.transcript,
    this.projectId,
    this.vendorId,
    this.convertedDraft,
  });

  final String transcript;
  final String? projectId;
  final String? vendorId;
  final CaptureDraft? convertedDraft;
}

/// Callback starting live speech dictation with access to the field updater.
typedef StartDictationCallback =
    void Function(
      String currentTranscript,
      ValueChanged<String> onTranscriptUpdated,
    );

/// Voice capture (`POST /captures/voice`) supporting live Malayalam & English
/// speech recognition, audio recording, audio attachment, transcript entry, and
/// live conversion into a structured material bill draft.
class VoiceCaptureDialog extends StatefulWidget {
  const VoiceCaptureDialog({
    required this.vendors,
    required this.projects,
    required this.requireProject,
    required this.onSubmit,
    required this.onCancel,
    this.initialProjectId,
    this.audioFileName,
    this.isRecording = false,
    this.isListening = false,
    this.speechLanguage = VoiceSpeechLanguage.auto,
    this.onSpeechLanguageChanged,
    this.onStartDictation,
    this.onStopDictation,
    this.audioFailure,
    this.onStartRecording,
    this.onStopRecording,
    this.onPickAudio,
    this.onClearAudio,
    this.isSubmitting = false,
    this.failure,
    super.key,
  });

  final List<VendorOption> vendors;
  final List<ProjectOption> projects;

  /// The signed-in role must link the capture to a project (see
  /// `MaterialsPermissions.mustLinkProject`).
  final bool requireProject;
  final String? initialProjectId;
  final String? audioFileName;
  final bool isRecording;
  final bool isListening;
  final VoiceSpeechLanguage speechLanguage;
  final ValueChanged<VoiceSpeechLanguage>? onSpeechLanguageChanged;
  final StartDictationCallback? onStartDictation;
  final VoidCallback? onStopDictation;
  final Failure? audioFailure;
  final VoidCallback? onStartRecording;
  final VoidCallback? onStopRecording;
  final VoidCallback? onPickAudio;
  final VoidCallback? onClearAudio;
  final bool isSubmitting;
  final Failure? failure;
  final ValueChanged<VoiceCaptureValues> onSubmit;
  final VoidCallback onCancel;

  @override
  State<VoiceCaptureDialog> createState() => _VoiceCaptureDialogState();
}

class _VoiceCaptureDialogState extends State<VoiceCaptureDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _transcript;
  String? _projectId;
  String? _vendorId;
  bool _vendorManuallyPicked = false;

  @override
  void initState() {
    super.initState();
    _transcript = TextEditingController();
    _projectId = widget.initialProjectId;
  }

  @override
  void dispose() {
    _transcript.dispose();
    super.dispose();
  }

  void _applyDictatedText(String nextText) {
    if (!mounted) return;
    _transcript.value = TextEditingValue(
      text: nextText,
      selection: TextSelection.collapsed(offset: nextText.length),
    );
    _reparse();
  }

  void _reparse() {
    final parsed = VoiceBillParser.parse(
      _transcript.text,
      vendors: widget.vendors,
    );
    setState(() {
      if (!_vendorManuallyPicked && parsed.vendorId != null) {
        _vendorId = parsed.vendorId;
      }
    });
  }

  void _submit() {
    if (widget.isSubmitting || widget.isRecording || widget.isListening) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final text = _transcript.text.trim();
    final parsed = VoiceBillParser.parse(text, vendors: widget.vendors);
    final selectedVendor = _vendorId ?? parsed.vendorId;
    final draft = parsed.hasBillData
        ? parsed
              .toCaptureDraft(projectId: _projectId)
              .copyWith(
                vendorId: selectedVendor,
              )
        : null;
    widget.onSubmit(
      VoiceCaptureValues(
        transcript: text,
        projectId: _projectId,
        vendorId: selectedVendor,
        convertedDraft: draft,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final busy = widget.isSubmitting;
    final recording = widget.isRecording;
    final listening = widget.isListening;
    final capturing = recording || listening;
    final failure = widget.failure;
    final audioFailure = widget.audioFailure;
    final audioName = widget.audioFileName;
    final fieldErrors = failure == null
        ? const <String, String>{}
        : failureFieldErrors(failure);
    final parsed = VoiceBillParser.parse(
      _transcript.text,
      vendors: widget.vendors,
    );

    return ModuleDialogFrame(
      title: 'Voice transcript',
      subtitle:
          'Speak or type in English or Malayalam to convert straight into a bill draft.',
      maxWidth: 600,
      busy: busy,
      onClose: widget.onCancel,
      onSubmitShortcut: _submit,
      actions: [
        OutlinedButton(
          onPressed: busy ? null : widget.onCancel,
          child: const Text('Cancel'),
        ),
        SubmitButton(
          label: 'Create draft',
          isSubmitting: busy,
          onPressed: _submit,
        ),
      ],
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            if (failure != null)
              Callout(
                message: failureMessage(failure),
                tone: CalloutTone.danger,
              ),
            if (audioFailure != null)
              Callout(
                message: failureMessage(audioFailure),
                tone: CalloutTone.danger,
              ),
            if (widget.onSpeechLanguageChanged != null ||
                widget.onStartDictation != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  if (widget.onSpeechLanguageChanged case final onLang?)
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Speech language:',
                          style: context.textTheme.bodySmall?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        for (final lang in VoiceSpeechLanguage.values)
                          ChoiceChip(
                            label: Text(lang.label),
                            selected: widget.speechLanguage == lang,
                            onSelected: busy || capturing
                                ? null
                                : (_) => onLang(lang),
                          ),
                      ],
                    ),
                ],
              ),
            if (widget.onStartDictation != null ||
                widget.onStartRecording != null ||
                widget.onPickAudio != null)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (listening)
                    FilledButton.tonalIcon(
                      onPressed: busy ? null : widget.onStopDictation,
                      icon: const Icon(LucideIcons.square, size: 15),
                      label: const Text('Stop dictation'),
                    )
                  else if (widget.onStartDictation case final startDictation?)
                    FilledButton.tonalIcon(
                      onPressed: busy || recording
                          ? null
                          : () => startDictation(
                              _transcript.text,
                              _applyDictatedText,
                            ),
                      icon: const Icon(LucideIcons.mic, size: 16),
                      label: const Text('Speak (EN / ML)'),
                    ),
                  if (recording)
                    FilledButton.tonalIcon(
                      onPressed: busy ? null : widget.onStopRecording,
                      icon: const Icon(LucideIcons.square, size: 15),
                      label: const Text('Stop recording'),
                    )
                  else if (widget.onStartRecording case final start?)
                    OutlinedButton.icon(
                      onPressed: busy || listening ? null : start,
                      icon: const Icon(LucideIcons.mic, size: 16),
                      label: const Text('Record voice'),
                    ),
                  if (widget.onPickAudio case final pickAudio?)
                    OutlinedButton.icon(
                      onPressed: busy || capturing ? null : pickAudio,
                      icon: const Icon(LucideIcons.paperclip, size: 16),
                      label: const Text('Attach audio'),
                    ),
                ],
              ),
            if (audioName != null)
              ListTile(
                key: const ValueKey('voice-audio-chip'),
                contentPadding: EdgeInsets.zero,
                leading: const Icon(LucideIcons.mic, size: 18),
                title: Text(
                  audioName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: const Text('Ready to upload with this capture'),
                trailing: IconButton(
                  tooltip: 'Remove audio',
                  onPressed: busy || capturing ? null : widget.onClearAudio,
                  icon: const Icon(LucideIcons.x, size: 16),
                ),
              ),
            LabeledTextField(
              label: audioName == null
                  ? 'Transcript'
                  : 'Notes or transcript (optional)',
              controller: _transcript,
              isRequired: audioName == null,
              enabled: !busy,
              minLines: 3,
              maxLines: 8,
              hintText:
                  'EN: 50 bags cement at 498 from Kaveri\n'
                  'ML: 50 ചാക്ക് സിമന്റ് 498 രൂപ വീതം',
              errorText: fieldErrors['transcript'] ?? fieldErrors['audio'],
              onChanged: (_) => _reparse(),
              validator: (v) => audioName == null && (v?.trim() ?? '').isEmpty
                  ? 'Provide a transcript or record/attach audio.'
                  : null,
            ),
            if (parsed.hasBillData) _ParsedBillPreview(parsed: parsed),
            DropdownButtonFormField<String?>(
              key: const ValueKey('voice-projectId'),
              initialValue: _projectId,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: widget.requireProject ? 'Project *' : 'Project',
                helperText: widget.requireProject
                    ? 'Required. Choose one of your assigned projects.'
                    : null,
                errorText: fieldErrors['projectId'],
              ),
              items: [
                if (!widget.requireProject)
                  const DropdownMenuItem<String?>(child: Text('No project')),
                for (final p in widget.projects)
                  DropdownMenuItem<String?>(
                    value: p.id,
                    child: Text(
                      '${p.name} · ${p.clientName}',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: busy ? null : (id) => setState(() => _projectId = id),
              validator: (value) => widget.requireProject && value == null
                  ? RecordFormValidators.requiredMessage
                  : null,
            ),
            DropdownButtonFormField<String?>(
              key: ValueKey('voice-vendorId-${_vendorId ?? 'none'}'),
              initialValue: _vendorId,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Vendor'),
              items: [
                const DropdownMenuItem<String?>(child: Text('Not chosen')),
                for (final v in widget.vendors)
                  DropdownMenuItem<String?>(
                    value: v.id,
                    child: Text(v.name, overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: busy
                  ? null
                  : (id) => setState(() {
                      _vendorManuallyPicked = true;
                      _vendorId = id;
                    }),
            ),
          ],
        ),
      ),
    );
  }
}

class _ParsedBillPreview extends StatelessWidget {
  const _ParsedBillPreview({required this.parsed});

  final ParsedVoiceBill parsed;

  @override
  Widget build(BuildContext context) {
    final preview = MaterialBillCalculator.preview(
      lines: parsed.lines,
      freight: parsed.freight,
      loading: parsed.loading,
      otherCharges: Decimal.zero,
      otherAdjustment: Decimal.zero,
      rounding: Decimal.zero,
    );
    return SurfaceCard(
      key: const ValueKey('voice-bill-preview'),
      title: 'Converted bill format',
      subtitle: 'Detected: ${parsed.detectedLanguage.label}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 6,
        children: [
          if (parsed.vendorName != null) Text('Vendor: ${parsed.vendorName}'),
          if (parsed.billNumber != null) Text('Bill no.: ${parsed.billNumber}'),
          if (parsed.billDate != null)
            Text('Bill date: ${formatDate(parsed.billDate!)}'),
          for (final (i, line) in parsed.lines.indexed)
            Text(
              '${i + 1}. ${line.itemName}${line.isReturn ? ' (return)' : ''} · '
              '${line.quantity} ${line.unit} × ${formatMoney(line.rate)} = '
              '${formatMoney(MaterialBillCalculator.lineAmount(line.quantity, line.rate))}',
            ),
          if (parsed.freight > Decimal.zero)
            Text('Freight: ${formatMoney(parsed.freight)}'),
          if (parsed.loading > Decimal.zero)
            Text('Loading: ${formatMoney(parsed.loading)}'),
          if (parsed.lines.isNotEmpty ||
              parsed.freight > Decimal.zero ||
              parsed.loading > Decimal.zero)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Preview net total: ${formatMoney(preview.netAmount)}',
                style: context.textTheme.titleSmall,
              ),
            ),
        ],
      ),
    );
  }
}
