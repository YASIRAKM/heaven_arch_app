import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/app_provider_observer.dart';
import 'package:heavens_architecture/app/di/feature_bindings.dart';
import 'package:heavens_architecture/core/config/app_config.dart';
import 'package:heavens_architecture/core/logging/app_logger.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Initializes platform services, global error handling and the
/// Riverpod container, then runs the app.
Future<void> bootstrap(Widget Function() builder) async {
  final logger = ConsoleAppLogger();

  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (details) => logger.error(
        details.exceptionAsString(),
        error: details.exception,
        stackTrace: details.stack,
      );

      // Built before runApp so a bad API_BASE_URL fails at startup.
      final config = AppConfig.fromEnvironment();
      final prefs = await SharedPreferences.getInstance();

      runApp(
        ProviderScope(
          observers: [AppProviderObserver(logger)],
          overrides: [
            appConfigProvider.overrideWithValue(config),
            appLoggerProvider.overrideWithValue(logger),
            sharedPreferencesProvider.overrideWithValue(prefs),
            ...featureBindings,
          ],
          child: builder(),
        ),
      );
    },
    (error, stackTrace) =>
        logger.error('Uncaught error', error: error, stackTrace: stackTrace),
  );
}
