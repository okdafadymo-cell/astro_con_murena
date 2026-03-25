// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Astro Con Murena';

  @override
  String get home => 'Home';

  @override
  String get settings => 'Settings';

  @override
  String get profile => 'Profile';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get logout => 'Logout';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get name => 'Name';

  @override
  String get signIn => 'Sign In';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get createAccount => 'Create account';

  @override
  String get passwordResetEmailSent => 'Password reset email sent';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get theme => 'Theme';

  @override
  String get chooseAppTheme => 'Choose app theme';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';

  @override
  String get astrology => 'Astrology';

  @override
  String get aiQuestions => 'AI Questions';

  @override
  String get consultations => 'Consultations';

  @override
  String get chat => 'Chat';

  @override
  String get payments => 'Payments';

  @override
  String get courses => 'Courses';

  @override
  String get books => 'Books';

  @override
  String get admin => 'Admin';

  @override
  String get retry => 'Retry';

  @override
  String pageNotFound(String uri) {
    return 'Page not found: $uri';
  }

  @override
  String featureComingSoon(String title) {
    return '$title feature';
  }

  @override
  String get emailRequired => 'Email is required';

  @override
  String get invalidEmailFormat => 'Invalid email format';

  @override
  String fieldIsRequired(String fieldName) {
    return '$fieldName is required';
  }

  @override
  String fieldMinLength(String fieldName, int min) {
    return '$fieldName must be at least $min characters';
  }

  @override
  String get language => 'Language';

  @override
  String get chooseLanguage => 'Choose app language';

  @override
  String get languageFollowDevice => 'Follow device';

  @override
  String get quickAccess => 'Quick access';

  @override
  String get askAi => 'Ask AI';

  @override
  String get dailyHoroscope => 'Daily Horoscope';

  @override
  String get weeklyHoroscope => 'Weekly Horoscope';

  @override
  String get bookConsultation => 'Book Consultation';

  @override
  String get myConsultations => 'My Consultations';

  @override
  String get myPayments => 'My Payments';

  @override
  String get zodiacProfiles => 'Zodiac Profiles';

  @override
  String get astrologyArticles => 'Astrology Articles';

  @override
  String get notifications => 'Notifications';

  @override
  String get premium => 'Premium';

  @override
  String get languageSettings => 'Language';

  @override
  String get personalizedHoroscope => 'Personalized Horoscope';

  @override
  String get birthDate => 'Birth date';

  @override
  String get getHoroscope => 'Get horoscope';

  @override
  String get firstQuestionFree => 'First question free';

  @override
  String get secondQuestionCosts => 'Second question costs 10€';

  @override
  String get payToUnlock => 'Pay 10€ to ask another question';

  @override
  String get pay => 'Pay';

  @override
  String get noNotifications => 'No notifications';

  @override
  String get noContent => 'No content yet';

  @override
  String get loadMore => 'Load more';

  @override
  String get bookConsultationDesc => 'Book a consultation with our astrologers';

  @override
  String get myConsultationsDesc => 'View your upcoming and past consultations';

  @override
  String get myPaymentsDesc => 'View your payment history';

  @override
  String get upgradeToPremium => 'Upgrade to Premium';

  @override
  String get premiumBenefits =>
      'Unlimited AI questions, exclusive content, and more.';

  @override
  String get subscribe => 'Subscribe';

  @override
  String get adminDashboard => 'Admin Dashboard';

  @override
  String get coursesList => 'Courses';

  @override
  String get booksList => 'Books';

  @override
  String get consultationBooked => 'Consultation booked';

  @override
  String get letturaManoPoint1 =>
      'Hand observation as element-frequency (earth, fire, water, air)';

  @override
  String get letturaManoPoint2 =>
      'Analysis through the combination of main signs';

  @override
  String get letturaManoPoint3 => 'Reading of palm signs and mounts';

  @override
  String get letturaManoPoint4 => 'Answers about talents and predispositions';

  @override
  String get letturaElementoTitle => 'Element Reading (soul path)';

  @override
  String get letturaElementoSubtitle => 'Soul origin and evolutionary mission';

  @override
  String get letturaElementoDescription =>
      'Element: recognizes our soul origin and the evolutionary mission through alchemical elements and celestial traces';

  @override
  String get letturaElementoWhatIncludesTitle =>
      'What this consultation includes:';

  @override
  String get letturaElementoPoint1 => 'Alchemical elements and their influence';

  @override
  String get letturaElementoPoint2 => 'Traces towards the personal mission';

  @override
  String get send => 'Send';

  @override
  String get typeMessage => 'Type a message...';
}
