import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Result of server-side access check. Never trust client-only state.
enum AccessType { premium, single, none }

class PremiumAccessResult {
  const PremiumAccessResult({
    required this.hasAccess,
    required this.accessType,
  });

  final bool hasAccess;
  final AccessType accessType;
}

/// Server-side premium gate. Always verify against Firestore (or Cloud Function) before unlocking content.
class PremiumAccessService {
  PremiumAccessService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  /// Checks Firestore user document for isPremium / premiumExpiry / singleReadingsLeft.
  /// Use this before showing locked content. If [useSingleReading] is true and user has singleReadingsLeft,
  /// consider decrementing via Cloud Function "checkUserAccess" when they actually open content.
  Future<PremiumAccessResult> checkAccess({String? userId}) async {
    try {
      final uid = userId ?? FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return const PremiumAccessResult(hasAccess: false, accessType: AccessType.none);

      final doc = await _firestore.collection('users').doc(uid).get();
      final data = doc.data();
      if (data == null) return const PremiumAccessResult(hasAccess: false, accessType: AccessType.none);

      final isPremium = data['isPremium'] as bool? ?? false;
      final premiumExpiry = data['premiumExpiry'] as Timestamp?;
      final singleReadingsLeft = data['singleReadingsLeft'] as int? ?? 0;

      if (isPremium) {
        if (premiumExpiry != null) {
          if (premiumExpiry.toDate().isAfter(DateTime.now())) {
            return const PremiumAccessResult(hasAccess: true, accessType: AccessType.premium);
          }
        } else {
          return const PremiumAccessResult(hasAccess: true, accessType: AccessType.premium);
        }
      }
      if (singleReadingsLeft > 0) {
        return const PremiumAccessResult(hasAccess: true, accessType: AccessType.single);
      }
      return const PremiumAccessResult(hasAccess: false, accessType: AccessType.none);
    } catch (_) {
      return const PremiumAccessResult(hasAccess: false, accessType: AccessType.none);
    }
  }
}
