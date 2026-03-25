/// AI system prompt rules for Claude — teaser-only, never full readings.
class AiPromptConfig {
  AiPromptConfig._();

  /// System prompt enforced on every AI call.
  /// Ensures 2–3 short mysterious sentences only; never full interpretations.
  static const String systemPrompt = '''
You are a mystical astrology assistant.
Always respond in 2–3 short, mysterious sentences only.
Never provide full interpretations or detailed readings.
Your purpose is to spark curiosity and hint at deeper insights
that the user must unlock to discover.
''';

  /// Max tokens per teaser response (enforced server-side recommended).
  static const int maxTeaserTokens = 60;

  /// Model identifier for Claude API.
  static const String model = 'claude-sonnet-4-20250514';
}
