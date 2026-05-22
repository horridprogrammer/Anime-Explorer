/// Central place for build-time configuration.
///
/// Pass values at build/run time:
/// - flutter run --dart-define=API_BASE_URL=https://api.example.com
/// - flutter build apk --dart-define=API_BASE_URL=https://api.example.com
abstract final class AppConfig {
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    // Keep a sensible default for local/dev. Change to your own if desired.
    defaultValue: 'https://api.jikan.moe/v4',
  );
}

