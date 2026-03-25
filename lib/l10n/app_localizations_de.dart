// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Astro Con Murena';

  @override
  String get home => 'Startseite';

  @override
  String get settings => 'Einstellungen';

  @override
  String get profile => 'Profil';

  @override
  String get login => 'Anmelden';

  @override
  String get register => 'Registrieren';

  @override
  String get logout => 'Abmelden';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get confirmPassword => 'Passwort bestätigen';

  @override
  String get name => 'Name';

  @override
  String get signIn => 'Anmelden';

  @override
  String get signInWithGoogle => 'Mit Google anmelden';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get passwordResetEmailSent =>
      'E-Mail zum Zurücksetzen des Passworts gesendet';

  @override
  String get passwordsDoNotMatch => 'Die Passwörter stimmen nicht überein';

  @override
  String get theme => 'Design';

  @override
  String get chooseAppTheme => 'App-Design wählen';

  @override
  String get light => 'Hell';

  @override
  String get dark => 'Dunkel';

  @override
  String get system => 'System';

  @override
  String get astrology => 'Astrologie';

  @override
  String get aiQuestions => 'KI-Fragen';

  @override
  String get consultations => 'Beratungen';

  @override
  String get chat => 'Chat';

  @override
  String get payments => 'Zahlungen';

  @override
  String get courses => 'Kurse';

  @override
  String get books => 'Bücher';

  @override
  String get admin => 'Admin';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String pageNotFound(String uri) {
    return 'Seite nicht gefunden: $uri';
  }

  @override
  String featureComingSoon(String title) {
    return '$title-Funktion';
  }

  @override
  String get emailRequired => 'E-Mail ist erforderlich';

  @override
  String get invalidEmailFormat => 'Ungültiges E-Mail-Format';

  @override
  String fieldIsRequired(String fieldName) {
    return '$fieldName ist erforderlich';
  }

  @override
  String fieldMinLength(String fieldName, int min) {
    return '$fieldName muss mindestens $min Zeichen haben';
  }

  @override
  String get language => 'Sprache';

  @override
  String get chooseLanguage => 'App-Sprache wählen';

  @override
  String get languageFollowDevice => 'Gerät folgen';

  @override
  String get quickAccess => 'Schnellzugriff';

  @override
  String get askAi => 'KI fragen';

  @override
  String get dailyHoroscope => 'Tageshoroskop';

  @override
  String get weeklyHoroscope => 'Wochenhoroskop';

  @override
  String get bookConsultation => 'Beratung buchen';

  @override
  String get myConsultations => 'Meine Beratungen';

  @override
  String get myPayments => 'Meine Zahlungen';

  @override
  String get zodiacProfiles => 'Tierkreisprofile';

  @override
  String get astrologyArticles => 'Astrologie-Artikel';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get premium => 'Premium';

  @override
  String get languageSettings => 'Sprache';

  @override
  String get personalizedHoroscope => 'Personalisierter Horoskop';

  @override
  String get birthDate => 'Geburtsdatum';

  @override
  String get getHoroscope => 'Horoskop abrufen';

  @override
  String get firstQuestionFree => 'Erste Frage kostenlos';

  @override
  String get secondQuestionCosts => 'Zweite kostet 10€';

  @override
  String get payToUnlock => 'Zahlen Sie 10€ für eine weitere Frage';

  @override
  String get pay => 'Bezahlen';

  @override
  String get noNotifications => 'Keine Benachrichtigungen';

  @override
  String get noContent => 'Noch kein Inhalt';

  @override
  String get loadMore => 'Mehr laden';

  @override
  String get bookConsultationDesc => 'Beratung buchen';

  @override
  String get myConsultationsDesc => 'Vergangene und kommende Beratungen';

  @override
  String get myPaymentsDesc => 'Zahlungshistorie';

  @override
  String get upgradeToPremium => 'Auf Premium upgraden';

  @override
  String get premiumBenefits => 'Unbegrenzte KI-Fragen und exklusive Inhalte.';

  @override
  String get subscribe => 'Abonnieren';

  @override
  String get adminDashboard => 'Admin-Dashboard';

  @override
  String get coursesList => 'Kurse';

  @override
  String get booksList => 'Bücher';

  @override
  String get consultationBooked => 'Beratung gebucht';

  @override
  String get letturaManoPoint1 =>
      'Beobachtung der Hand als Element-Frequenz (Erde, Feuer, Wasser, Luft)';

  @override
  String get letturaManoPoint2 =>
      'Analyse durch die Kombination der Hauptzeichen';

  @override
  String get letturaManoPoint3 => 'Lesen der Zeichen und Hügel der Handfläche';

  @override
  String get letturaManoPoint4 => 'Antworten über Talente und Veranlagungen';

  @override
  String get letturaElementoTitle => 'Element-Lesung (Seelenspur)';

  @override
  String get letturaElementoSubtitle =>
      'Seelenursprung und evolutionäre Mission';

  @override
  String get letturaElementoDescription =>
      'Element: erkennt unseren Seelenursprung und die evolutionäre Mission durch alchemistische Elemente und himmlische Spuren';

  @override
  String get letturaElementoWhatIncludesTitle =>
      'Was diese Beratung beinhaltet:';

  @override
  String get letturaElementoPoint1 =>
      'Alchemistische Elemente und ihr Einfluss';

  @override
  String get letturaElementoPoint2 => 'Spuren zur persönlichen Mission';

  @override
  String get send => 'Senden';

  @override
  String get typeMessage => 'Nachricht eingeben...';
}
