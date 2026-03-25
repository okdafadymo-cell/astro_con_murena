import 'package:cloud_firestore/cloud_firestore.dart';

/// Single admin account for the app.
const String adminEmail = 'Murena@damanhur.org';

/// Returns true if [email] matches the admin email (case-insensitive).
bool isAdmin(String? email) {
  return email?.toLowerCase() == adminEmail.toLowerCase();
}

/// Loads admin emails from Firestore /config/admins (field 'emails').
/// Used by Admin Panel Users view for "Make Admin" and admin badges.
/// Defaults to [adminEmail] if doc or field missing.
Future<List<String>> getAdminEmails() async {
  try {
    final doc = await FirebaseFirestore.instance
        .collection('config')
        .doc('admins')
        .get();
    final data = doc.data();
    final list = data?['emails'];
    if (list is List) {
      return list.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
    }
  } catch (_) {}
  return [adminEmail];
}
