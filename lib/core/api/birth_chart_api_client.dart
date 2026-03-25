import 'dart:convert';

import 'package:http/http.dart' as http;

/// Result of birth chart calculation — only Sun, Moon, Rising for personalization.
/// Full chart is never shown to the user for free.
class BirthChartResult {
  const BirthChartResult({
    required this.sunSign,
    required this.moonSign,
    required this.risingSign,
  });

  final String sunSign;
  final String moonSign;
  final String risingSign;
}

/// Client for RapidAPI Astrologer API (astrologer.p.rapidapi.com).
/// Sends date_of_birth, time_of_birth, city_of_birth; returns only Sun, Moon, Rising.
class BirthChartApiClient {
  BirthChartApiClient({
    required this.rapidApiKey,
    String? baseUrl,
  }) : _baseUrl = baseUrl ?? 'https://astrologer.p.rapidapi.com';

  final String rapidApiKey;
  final String _baseUrl;

  /// Fetches birth chart and extracts only Sun, Moon, Rising signs.
  /// Returns null on any failure (network, API error, parse error).
  Future<BirthChartResult?> fetchChart({
    required DateTime dateOfBirth,
    required String timeOfBirth,
    required String cityOfBirth,
    String nation = 'GB',
  }) async {
    if (rapidApiKey.isEmpty) return null;
    try {
      final parts = timeOfBirth.split(RegExp(r'[:\s]'));
      final hour = parts.isNotEmpty ? int.tryParse(parts[0]) ?? 12 : 12;
      final minute = parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;

      final body = {
        'subject': {
          'name': 'User',
          'year': dateOfBirth.year,
          'month': dateOfBirth.month,
          'day': dateOfBirth.day,
          'hour': hour,
          'minute': minute,
          'city': cityOfBirth,
          'nation': nation,
        },
      };

      final response = await http
          .post(
            Uri.parse('$_baseUrl/api/v5/chart/natal'),
            headers: {
              'X-RapidAPI-Key': rapidApiKey,
              'X-RapidAPI-Host': 'astrologer.p.rapidapi.com',
              'Content-Type': 'application/json',
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) return null;
      final data = jsonDecode(response.body) as Map<String, dynamic>?;
      if (data == null) return null;

      final chartData = data['data'] as Map<String, dynamic>?;
      if (chartData == null) return null;

      final sun = chartData['sun'] as Map<String, dynamic>?;
      final moon = chartData['moon'] as Map<String, dynamic>?;
      final firstHouse = chartData['first_house'] as Map<String, dynamic>?;
      final ascendant = chartData['firstHouse'] as Map<String, dynamic>? ?? firstHouse;

      final sunSign = (sun?['sign'] ?? sun?['sign_name'])?.toString() ?? '';
      final moonSign = (moon?['sign'] ?? moon?['sign_name'])?.toString() ?? '';
      final risingSign = (ascendant?['sign'] ?? ascendant?['sign_name'])?.toString() ?? '';

      if (sunSign.isEmpty) return null;
      return BirthChartResult(
        sunSign: sunSign,
        moonSign: moonSign.isNotEmpty ? moonSign : sunSign,
        risingSign: risingSign.isNotEmpty ? risingSign : sunSign,
      );
    } catch (_) {
      return null;
    }
  }
}
