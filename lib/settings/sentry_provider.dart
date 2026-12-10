import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:your_schedule/util/logger.dart';
import 'package:your_schedule/util/shared_preferences.dart';

part 'sentry_provider.g.dart';

@Riverpod(keepAlive: true)
class SentrySettings extends _$SentrySettings {
  @override
  bool? build() {
    return sharedPreferences.getBool('sentryEnabled');
  }

  Future<void> setSentryEnabled(bool enabled) async {
    getLogger().d('Sentry consent changed to: $enabled');
    await sharedPreferences.setBool('sentryEnabled', enabled);
    enabled ? await enableSentry() : await disableSentry();
    state = enabled;
  }
}

Future<void> enableSentry() async {
  // Fork: Fehlerberichte sind deaktiviert. Die DSN des Original-Projekts
  // wurde entfernt, es wird nichts an Sentry gesendet.
  return;
}

Future<void> disableSentry() async {
  if (!Sentry.isEnabled) {
    return;
  }
  await Sentry.close();
}