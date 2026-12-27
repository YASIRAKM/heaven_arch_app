import 'dart:async';
import 'dart:ui';

import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:speech_to_text/speech_to_text.dart';

/// Language preference for live voice-to-bill dictation.
enum VoiceSpeechLanguage {
  auto('Auto (EN + ML)'),
  english('English'),
  malayalam('മലയാളം')
  ;

  const VoiceSpeechLanguage(this.label);

  final String label;
}

/// Callback receiving incremental recognized speech text.
typedef SpeechResultCallback =
    void Function(String text, {required bool isFinal});

/// Live speech-to-text recognition service supporting English and Malayalam
/// (`F14`, injectable for tests).
abstract interface class VoiceSpeechService {
  /// Starts listening and streams recognized words to [onResult].
  /// Throws `FileAccessException` when speech recognition is unavailable or
  /// microphone permission is denied.
  Future<void> startListening({
    required VoiceSpeechLanguage language,
    required SpeechResultCallback onResult,
    VoidCallback? onDone,
    void Function(String message)? onError,
  });

  /// Stops active listening cleanly.
  Future<void> stopListening();

  /// Cancels active listening.
  Future<void> cancel();
}

/// Resolves the best device locale id for [language] from [availableLocales].
String? resolveSpeechLocaleId(
  VoiceSpeechLanguage language,
  List<String> availableLocales, {
  String? systemLocaleId,
}) {
  if (availableLocales.isEmpty) {
    return switch (language) {
      VoiceSpeechLanguage.malayalam => 'ml_IN',
      VoiceSpeechLanguage.english => 'en_IN',
      VoiceSpeechLanguage.auto => systemLocaleId ?? 'en_IN',
    };
  }
  String? findPrefix(List<String> prefixes) {
    for (final prefix in prefixes) {
      final lowerPrefix = prefix.toLowerCase();
      for (final locale in availableLocales) {
        final norm = locale.toLowerCase().replaceAll('-', '_');
        if (norm == lowerPrefix || norm.startsWith('${lowerPrefix}_')) {
          return locale;
        }
      }
    }
    return null;
  }

  return switch (language) {
    VoiceSpeechLanguage.malayalam => findPrefix(['ml_in', 'ml']) ?? 'ml_IN',
    VoiceSpeechLanguage.english =>
      findPrefix(['en_in', 'en_gb', 'en_us', 'en']) ?? 'en_IN',
    VoiceSpeechLanguage.auto =>
      (systemLocaleId != null &&
              (systemLocaleId.toLowerCase().startsWith('ml') ||
                  systemLocaleId.toLowerCase().startsWith('en')))
          ? systemLocaleId
          : (findPrefix(['en_in', 'ml_in', 'en', 'ml']) ?? systemLocaleId),
  };
}

/// [VoiceSpeechService] backed by `speech_to_text`.
final class PlatformVoiceSpeechService implements VoiceSpeechService {
  PlatformVoiceSpeechService({SpeechToText? speech})
    : _speech = speech ?? SpeechToText();

  final SpeechToText _speech;
  bool _initialized = false;
  VoidCallback? _onDone;
  void Function(String message)? _onError;

  @override
  Future<void> startListening({
    required VoiceSpeechLanguage language,
    required SpeechResultCallback onResult,
    VoidCallback? onDone,
    void Function(String message)? onError,
  }) async {
    _onDone = onDone;
    _onError = onError;
    try {
      if (!_initialized) {
        _initialized = await _speech.initialize(
          onStatus: (status) {
            if (status == 'done' || status == 'notListening') {
              _onDone?.call();
            }
          },
          onError: (err) {
            _onError?.call(err.errorMsg);
            _onDone?.call();
          },
        );
      }
      if (!_initialized) {
        throw const FileAccessException(
          'Speech recognition is unavailable or microphone permission was denied.',
        );
      }
      final locales = await _speech.locales();
      final system = await _speech.systemLocale();
      final localeId = resolveSpeechLocaleId(
        language,
        [for (final l in locales) l.localeId],
        systemLocaleId: system?.localeId,
      );
      await _speech.listen(
        onResult: (result) =>
            onResult(result.recognizedWords, isFinal: result.finalResult),
        listenOptions: SpeechListenOptions(
          listenMode: ListenMode.dictation,
          cancelOnError: true,
          localeId: localeId,
        ),
      );
    } on FileAccessException {
      rethrow;
    } on Object catch (e) {
      throw FileAccessException(
        'Could not start speech recognition: $e',
      );
    }
  }

  @override
  Future<void> stopListening() async {
    try {
      await _speech.stop();
    } on Object {
      // Ignore stop errors if already inactive.
    }
  }

  @override
  Future<void> cancel() async {
    try {
      await _speech.cancel();
    } on Object {
      // Ignore cancel errors if already inactive.
    }
  }
}
