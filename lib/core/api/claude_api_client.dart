import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;

import 'ai_prompt_config.dart';

/// Fallback teasers when Claude API fails (timeout, network, limit).
/// User never sees an error; one is picked at random.
const _fallbackTeasers = [
  'The cosmos is aligning forces in your favor today.',
  'A hidden planetary shift is influencing your path.',
  'Your energy field is responding to cosmic changes.',
  'The stars hold a message for you — are you ready?',
  'Something is shifting in your chart today.',
];

final _random = Random();

/// Claude API client for AI cosmic teasers.
/// Never returns full readings; use [getTeaser] only.
class ClaudeApiClient {
  ClaudeApiClient({
    required this.apiKey,
    String? baseUrl,
  }) : _baseUrl = baseUrl ?? 'https://api.anthropic.com/v1';

  final String apiKey;
  final String _baseUrl;

  static const _version = '2023-06-01';

  /// Returns a random fallback teaser (used on API failure or empty response).
  static String getRandomFallback() {
    return _fallbackTeasers[_random.nextInt(_fallbackTeasers.length)];
  }

  /// Validates and trims AI response: max 300 chars, max 2 sentences, fallback if empty.
  String validateAIResponse(String response) {
    String result = response.trim();
    if (result.isEmpty) return getRandomFallback();
    if (result.length > 300) {
      result = result.substring(0, 300).trim();
    }
    final sentences = result.split(RegExp(r'\.\s+'));
    if (sentences.length > 2) {
      result = '${sentences.take(2).join('. ').trim()}.';
    }
    if (result.trim().isEmpty) return getRandomFallback();
    return result.trim();
  }

  /// Fetches a short teaser (2–3 lines max). On any failure, shows random fallback (no error to user).
  Future<String> getTeaser({
    required String userMessage,
    String? birthContext,
    int maxTokens = 60,
  }) async {
    if (apiKey.isEmpty) return getRandomFallback();
    try {
      final body = {
        'model': AiPromptConfig.model,
        'max_tokens': maxTokens,
        'stop_sequences': ['\n\n', '---'],
        'system': AiPromptConfig.systemPrompt,
        'messages': [
          {
            'role': 'user',
            'content': birthContext != null && birthContext.isNotEmpty
                ? '$userMessage\n\nUser context (use only for personalization, do not reveal details): $birthContext'
                : userMessage,
          },
        ],
      };

      final response = await http
          .post(
            Uri.parse('$_baseUrl/messages'),
            headers: {
              'x-api-key': apiKey,
              'anthropic-version': _version,
              'content-type': 'application/json',
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) return getRandomFallback();

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final content = data['content'] as List<dynamic>?;
      if (content == null || content.isEmpty) return getRandomFallback();

      final text = content
          .whereType<Map<String, dynamic>>()
          .where((e) => e['type'] == 'text')
          .map<String>((e) => e['text'] as String? ?? '')
          .join('')
          .trim();

      return validateAIResponse(text);
    } catch (_) {
      return getRandomFallback();
    }
  }
}
