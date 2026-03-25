import 'package:cloud_firestore/cloud_firestore.dart';

class AiHoroscopeService {
  const AiHoroscopeService._();

  static final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseFirestore.instance.collection('daily_horoscopes');

  static Future<Map<String, String>> getHoroscope(String zodiac) async {
    final docId = zodiac.toLowerCase();
    final doc = await _collection.doc(docId).get();
    if (!doc.exists) {
      return {
        'preview': '',
        'full': '',
      };
    }
    final data = doc.data() ?? {};
    final date = (data['date'] as String?) ?? '';
    // Optional: only trust today's horoscope; if mismatch, still return but caller can decide.
    final preview = (data['preview'] as String?) ?? '';
    final full = (data['full'] as String?) ?? '';

    return <String, String>{
      'date': date,
      'preview': preview,
      'full': full,
    };
  }
}

