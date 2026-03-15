/// API key for OpenRouter (and compatible endpoints).
/// Set via: flutter run --dart-define=OPENROUTER_API_KEY=your_key
/// Default is set for local development; for production use --dart-define and leave default empty.
const String openRouterApiKey = String.fromEnvironment(
  'OPENROUTER_API_KEY',
  defaultValue: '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',
);

bool get hasApiKey => openRouterApiKey.isNotEmpty;
