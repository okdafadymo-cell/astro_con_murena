import 'package:firebase_messaging/firebase_messaging.dart';

/// FCM service for cosmic event push notifications.
/// Call [initialize] at app startup; handle [onMessageOpenedApp] in main.
class FcmService {
  FcmService._();
  static final FcmService instance = FcmService._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  /// Initialize and request permission. Returns token for server.
  Future<String?> initialize() async {
    try {
      final settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      if (settings.authorizationStatus != AuthorizationStatus.authorized &&
          settings.authorizationStatus != AuthorizationStatus.provisional) {
        return null;
      }
      final token = await _messaging.getToken();
      return token;
    } catch (_) {
      return null;
    }
  }

  /// Subscribe to topic for cosmic events (e.g. "mercury_retrograde").
  Future<void> subscribeToTopic(String topic) async {
    try {
      await _messaging.subscribeToTopic(topic);
    } catch (_) {}
  }

  /// Handle notification when user taps it (open locked insight screen).
  /// main.dart should use FirebaseMessaging.onMessageOpenedApp.listen
  /// and navigate to data['route'] (e.g. /ai-insights) with data['event_id'].
  static Future<void> onMessageOpenedApp(RemoteMessage message) async {
    // Route and event_id available in message.data for navigation.
  }

  /// Background handler — must be top-level.
  @pragma('vm:entry-point')
  static Future<void> onBackgroundMessage(RemoteMessage message) async {}
}
