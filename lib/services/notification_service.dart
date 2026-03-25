import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'gemini_service.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// Only sets up local notification plugin + Android channels.
  /// No FCM, Firestore, Gemini, or horoscope/network calls here.
  static Future<void> initialize() async {
    try {
      const androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosSettings = DarwinInitializationSettings();
      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );
      await _localNotifications.initialize(initSettings);
    } catch (e) {
      debugPrint('NotificationService: local notifications init failed: $e');
      return;
    }

    try {
      final androidImplementation = _localNotifications
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      if (androidImplementation != null) {
        const channel = AndroidNotificationChannel(
          'zodiac_daily',
          'Daily Zodiac',
          description: 'Daily zodiac messages',
          importance: Importance.high,
        );
        await androidImplementation.createNotificationChannel(channel);
      }
    } catch (e) {
      debugPrint('NotificationService: create channel failed: $e');
    }
  }

  /// Call only after user is logged in, zodiac is known, and UI is ready.
  /// Uses Gemini/network — never call from [initialize] or cold startup.
  static Future<void> sendDailyZodiacNotification(String zodiacSign) async {
    try {
      final data = await GeminiService.getHoroscopeWithCache(zodiacSign);
      final message =
          data['horoscope'] ?? 'Your cosmic energy is strong today ✨';

      final prefs = await SharedPreferences.getInstance();
      final today = DateTime.now();
      final notifKey = 'notif_sent_${today.year}-${today.month}-${today.day}';
      if (prefs.getBool(notifKey) == true) return;

      final androidDetails = AndroidNotificationDetails(
        'zodiac_daily',
        'Daily Zodiac',
        channelDescription: 'Daily zodiac messages',
        importance: Importance.high,
        priority: Priority.high,
        styleInformation: BigTextStyleInformation(message),
      );
      final notifDetails = NotificationDetails(
        android: androidDetails,
        iOS: const DarwinNotificationDetails(),
      );

      await _localNotifications.show(
        0,
        '✨ Your Daily $zodiacSign Message',
        message,
        notifDetails,
      );

      await prefs.setBool(notifKey, true);
    } catch (e) {
      debugPrint('Notification error: $e');
    }
  }
}
