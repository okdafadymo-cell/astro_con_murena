import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class GeminiService {
  static const String _apiKey = 'AIzaSyDnFcoq5bYmPaNaku3s9KCe0K2aKSFgJN4';
  static const String _model = 'gemini-1.5-flash';

  /// Generate daily horoscope text for a zodiac sign.
  static Future<Map<String, String>> getDailyHoroscope(String zodiacSign) async {
    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent?key=$_apiKey',
    );

    final prompt = '''
Generate a daily horoscope for $zodiacSign for today.
Respond in JSON format with these exact keys:
{
  "horoscope": "2-3 sentences daily reading",
  "lucky_number": "a number between 1-99",
  "lucky_color": "one color name",
  "mood": "one word mood",
  "compatibility": "one zodiac sign name",
  "energy": "high or medium or low",
  "image_prompt": "a detailed artistic prompt for generating an image that represents this horoscope reading, mystical cosmic style, no text in image"
}
Return ONLY the JSON, no extra text.
''';

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {'parts': [{'text': prompt}]}
        ],
        'generationConfig': {
          'temperature': 0.8,
          'maxOutputTokens': 500,
        },
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final candidates = data['candidates'] as List<dynamic>?;
      if (candidates != null &&
          candidates.isNotEmpty &&
          candidates[0] is Map<String, dynamic>) {
        final content = (candidates[0] as Map<String, dynamic>)['content'];
        if (content is Map<String, dynamic>) {
          final parts = content['parts'] as List<dynamic>?;
          if (parts != null && parts.isNotEmpty && parts[0] is Map<String, dynamic>) {
            final text = (parts[0] as Map<String, dynamic>)['text'] as String?;
            if (text != null && text.isNotEmpty) {
              final cleaned =
                  text.replaceAll('```json', '').replaceAll('```', '').trim();
              return Map<String, String>.from(
                jsonDecode(cleaned) as Map<String, dynamic>,
              );
            }
          }
        }
      }
    }
    throw Exception('Failed to get horoscope');
  }

  /// Generate image URL using Pollinations with Gemini-generated prompt.
  static String getImageUrl(String imagePrompt, String zodiacSign) {
    final encoded = Uri.encodeComponent(
      '$imagePrompt, $zodiacSign zodiac, cosmic mystical art, purple gold tones, no text, no letters',
    );
    return 'https://image.pollinations.ai/prompt/$encoded?width=400&height=250&nologo=true&seed=${DateTime.now().day}';
  }

  /// Cache key format: horoscope_Aries_2024-01-15
  static String _getCacheKey(String sign) {
    final today = DateTime.now();
    final y = today.year;
    final m = today.month.toString().padLeft(2, '0');
    final d = today.day.toString().padLeft(2, '0');
    return 'horoscope_${sign}_$y-$m-$d';
  }

  static Future<Map<String, String>?> getCachedHoroscope(String sign) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _getCacheKey(sign);
    final cached = prefs.getString(key);
    if (cached != null) {
      return Map<String, String>.from(
        jsonDecode(cached) as Map<String, dynamic>,
      );
    }
    return null;
  }

  static Future<void> cacheHoroscope(
    String sign,
    Map<String, String> data,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _getCacheKey(sign);
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    final oldKey =
        'horoscope_${sign}_${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}';
    await prefs.remove(oldKey);
    await prefs.setString(key, jsonEncode(data));
  }

  /// Returns cache if exists, otherwise fetches from Gemini.
  static Future<Map<String, String>> getHoroscopeWithCache(String sign) async {
    final cached = await getCachedHoroscope(sign);
    if (cached != null) return cached;

    final fresh = await getDailyHoroscope(sign);
    await cacheHoroscope(sign, fresh);
    return fresh;
  }

  /// Cache key for daily trait: daily_trait_Aries_2024-01-15
  static String _getDailyTraitCacheKey(String sign) {
    final t = DateTime.now();
    return 'daily_trait_${sign}_${t.year}-${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')}';
  }

  /// One short phrase about zodiac energy for today. Cached per day.
  static Future<String> getDailyTraitWithCache(String zodiacSign) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _getDailyTraitCacheKey(zodiacSign);
    final cached = prefs.getString(key);
    if (cached != null && cached.isNotEmpty) return cached;

    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent?key=$_apiKey',
    );
    final prompt =
        'Give me ONE short attractive phrase (max 10 words) about $zodiacSign energy for today. Make it mystical and inspiring. No hashtags. Return only the phrase, nothing else.';

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {'parts': [{'text': prompt}]}
        ],
        'generationConfig': {
          'temperature': 0.8,
          'maxOutputTokens': 80,
        },
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final candidates = data['candidates'] as List<dynamic>?;
      if (candidates != null &&
          candidates.isNotEmpty &&
          candidates[0] is Map<String, dynamic>) {
        final content = (candidates[0] as Map<String, dynamic>)['content'];
        if (content is Map<String, dynamic>) {
          final parts = content['parts'] as List<dynamic>?;
          if (parts != null &&
              parts.isNotEmpty &&
              parts[0] is Map<String, dynamic>) {
            final text =
                (parts[0] as Map<String, dynamic>)['text'] as String?;
            if (text != null) {
              final phrase = text.trim();
              await prefs.setString(key, phrase);
              return phrase;
            }
          }
        }
      }
    }
    return 'The stars align for you today.';
  }

  /// AI-generated daily image URL for a consultation. Cached per consultation per day.
  static Future<String> getConsultationImageUrl(
    String consultationId,
    List<String> themes,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now();
    final cacheKey = 'consult_img_${consultationId}_'
        '${today.year}-${today.month}-${today.day}';

    final cached = prefs.getString(cacheKey);
    if (cached != null && cached.isNotEmpty) return cached;

    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/'
      '$_model:generateContent?key=$_apiKey',
    );

    final prompt = '''
Create a SHORT image generation prompt (max 20 words) for a mystical
astrology consultation about: ${themes.join(', ')}.
Style: ethereal, cosmic, purple and gold tones, no text, cinematic.
Return ONLY the prompt text, nothing else.
''';

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {'parts': [{'text': prompt}]}
        ],
        'generationConfig': {'maxOutputTokens': 50},
      }),
    );

    String imagePrompt = themes.join(' mystical cosmic astrology ');

    if (response.statusCode == 200) {
      try {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final candidates = data['candidates'] as List<dynamic>?;
        if (candidates != null &&
            candidates.isNotEmpty &&
            candidates[0] is Map<String, dynamic>) {
          final content =
              (candidates[0] as Map<String, dynamic>)['content'];
          if (content is Map<String, dynamic>) {
            final parts = content['parts'] as List<dynamic>?;
            if (parts != null &&
                parts.isNotEmpty &&
                parts[0] is Map<String, dynamic>) {
              final text =
                  (parts[0] as Map<String, dynamic>)['text'] as String?;
              if (text != null && text.trim().isNotEmpty) {
                imagePrompt = text.trim();
              }
            }
          }
        }
      } catch (_) {}
    }

    final encoded = Uri.encodeComponent(
      '$imagePrompt, ethereal cosmic art, purple gold tones, '
      'cinematic lighting, no text, ultra detailed',
    );

    final imageUrl = 'https://image.pollinations.ai/prompt/$encoded'
        '?width=800&height=400&nologo=true'
        '&seed=${today.day + today.month}';

    await prefs.setString(cacheKey, imageUrl);
    return imageUrl;
  }
}
