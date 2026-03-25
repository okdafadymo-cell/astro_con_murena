import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:astro_con_murena/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'theme.dart';
import 'pages/splash_screen.dart';
import 'pages/home_page.dart';
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/profile_page.dart';
import 'pages/con_murena_page.dart';
import 'pages/community_page.dart';
import 'pages/admin_page.dart';
import 'pages/consultation_details_page.dart';
import 'pages/appointments_placeholder_page.dart';
import 'pages/personal_consultations_page.dart';
import 'pages/daily_horoscope_page.dart';
import 'pages/about_page.dart';
import 'pages/birthday_page.dart';
import 'features/ai_insights/presentation/ai_insights_feature.dart';
import 'features/premium_unlock/presentation/pages/paywall_page.dart';
import 'services/notification_service.dart';
import 'services/language_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase init error: $e');
  }

  try {
    await NotificationService.initialize();
  } catch (e) {
    debugPrint('Notification error: $e');
  }

  final languageService = LanguageService();
  try {
    await languageService.loadSavedLanguage();
  } catch (e) {
    debugPrint('Language service error: $e');
  }

  runApp(
    ChangeNotifierProvider.value(
      value: languageService,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageService>(
      builder: (context, languageService, _) {
        return MaterialApp(
          locale: languageService.currentLocale,
          onGenerateTitle: (context) =>
              AppLocalizations.of(context)?.appTitle ?? 'Astro Con Murena',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en'),
            Locale('it'),
            Locale('fr'),
            Locale('es'),
            Locale('de'),
            Locale('pt'),
            Locale('ar'),
            Locale('ko'),
            Locale('ja'),
            Locale('zh'),
          ],
          initialRoute: '/splash',
          routes: {
            '/splash': (context) => const SplashScreen(),
            '/login': (context) => const LoginPage(),
            '/signup': (context) => const SignupPage(),
            '/home': (context) => const HomePage(),
            '/profile': (context) => const ProfilePage(),
            '/con-murena': (context) => const ConMurenaPage(),
            '/conmurena': (context) => const ConMurenaPage(),
            '/community': (context) => const CommunityPage(),
            '/admin': (context) => const AdminPage(),
            '/consultation-details': (context) =>
                const ConsultationDetailsPage(),
            '/appointments': (context) => const AppointmentsPlaceholderPage(),
            '/personal-consultations': (context) =>
                const PersonalConsultationsPage(),
            '/horoscope': (context) => const DailyHoroscopePage(),
            '/about': (context) => const AboutPage(),
            '/birthday': (context) => const BirthdayPage(),
            '/ai-insights': (context) => buildAiInsightsFeature(),
            '/paywall': (context) => const PaywallPage(),
          },
        );
      },
    );
  }
}

/// Backwards-compatible name used elsewhere (tests, older code).
class AstroConMurenaApp extends StatelessWidget {
  const AstroConMurenaApp({super.key});

  @override
  Widget build(BuildContext context) => const MyApp();
}
