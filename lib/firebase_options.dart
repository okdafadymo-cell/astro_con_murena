// Firebase configuration. Replace placeholders with your project values from
// Firebase Console (Project settings > Your apps > Web app), or run in project root:
//   dart pub global activate flutterfire_cli
//   flutterfire configure

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    return web;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyDSTg0WzTM2yWzTYSE8Srq89kxOrirbDjs",
    appId: "1:190178528465:web:7837ef0e2e2e7f55bf09f0",
  measurementId:"G-WK7900XZD4",
    messagingSenderId: "190178528465",
    projectId: 'astro-con-murena',
    authDomain: 'astro-con-murena.firebaseapp.com',
    storageBucket: 'astro-con-murena.firebasestorage.app',
  );
}
