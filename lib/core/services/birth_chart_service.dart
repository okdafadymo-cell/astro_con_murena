import 'package:cloud_firestore/cloud_firestore.dart';

import '../api/birth_chart_api_client.dart';

/// Fetches birth chart (Sun, Moon, Rising) and saves to user profile.
/// Used only for AI personalization; full chart is never shown for free.
class BirthChartService {
  BirthChartService({
    required BirthChartApiClient apiClient,
    FirebaseFirestore? firestore,
  })  : _api = apiClient,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final BirthChartApiClient _api;
  final FirebaseFirestore _firestore;

  /// Gets chart context string for AI: "The user is a [Sun] with [Moon] moon and [Rising] rising."
  /// If user doc has sunSign, moonSign, risingSign uses them; else fetches from API and saves.
  Future<String?> getChartContextForUser({
    required String userId,
    DateTime? birthDate,
    String? timeOfBirth,
    String? cityOfBirth,
  }) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      final data = doc.data();
      if (data == null) return null;

      final String? sun = data['sunSign'] as String?;
      final String? moon = data['moonSign'] as String?;
      final String? rising = data['risingSign'] as String?;

      if (sun != null && sun.isNotEmpty && moon != null && rising != null) {
        return 'The user is a $sun with $moon moon and $rising rising. Generate a short 2-3 sentence mysterious teaser for today.';
      }

      if (birthDate == null || timeOfBirth == null || timeOfBirth.isEmpty || cityOfBirth == null || cityOfBirth.isEmpty) {
        return null;
      }

      final result = await _api.fetchChart(
        dateOfBirth: birthDate,
        timeOfBirth: timeOfBirth,
        cityOfBirth: cityOfBirth,
      );
      if (result == null) return null;

      await _firestore.collection('users').doc(userId).set({
        'sunSign': result.sunSign,
        'moonSign': result.moonSign,
        'risingSign': result.risingSign,
        'timeOfBirth': timeOfBirth,
        'cityOfBirth': cityOfBirth,
      }, SetOptions(merge: true));

      return 'The user is a ${result.sunSign} with ${result.moonSign} moon and ${result.risingSign} rising. Generate a short 2-3 sentence mysterious teaser for today.';
    } catch (_) {
      return null;
    }
  }
}
