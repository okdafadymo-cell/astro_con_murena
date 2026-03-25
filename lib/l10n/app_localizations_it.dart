// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Astro Con Murena';

  @override
  String get home => 'Home';

  @override
  String get settings => 'Impostazioni';

  @override
  String get profile => 'Profilo';

  @override
  String get login => 'Accedi';

  @override
  String get register => 'Registrati';

  @override
  String get logout => 'Esci';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Conferma password';

  @override
  String get name => 'Nome';

  @override
  String get signIn => 'Accedi';

  @override
  String get signInWithGoogle => 'Accedi con Google';

  @override
  String get forgotPassword => 'Password dimenticata?';

  @override
  String get createAccount => 'Crea account';

  @override
  String get passwordResetEmailSent =>
      'Email di reimpostazione password inviata';

  @override
  String get passwordsDoNotMatch => 'Le password non coincidono';

  @override
  String get theme => 'Tema';

  @override
  String get chooseAppTheme => 'Scegli il tema dell\'app';

  @override
  String get light => 'Chiaro';

  @override
  String get dark => 'Scuro';

  @override
  String get system => 'Sistema';

  @override
  String get astrology => 'Astrologia';

  @override
  String get aiQuestions => 'Domande AI';

  @override
  String get consultations => 'Consultazioni';

  @override
  String get chat => 'Chat';

  @override
  String get payments => 'Pagamenti';

  @override
  String get courses => 'Corsi';

  @override
  String get books => 'Libri';

  @override
  String get admin => 'Admin';

  @override
  String get retry => 'Riprova';

  @override
  String pageNotFound(String uri) {
    return 'Pagina non trovata: $uri';
  }

  @override
  String featureComingSoon(String title) {
    return 'Funzionalità $title';
  }

  @override
  String get emailRequired => 'L\'email è obbligatoria';

  @override
  String get invalidEmailFormat => 'Formato email non valido';

  @override
  String fieldIsRequired(String fieldName) {
    return '$fieldName è obbligatorio';
  }

  @override
  String fieldMinLength(String fieldName, int min) {
    return '$fieldName deve essere di almeno $min caratteri';
  }

  @override
  String get language => 'Lingua';

  @override
  String get chooseLanguage => 'Scegli la lingua dell\'app';

  @override
  String get languageFollowDevice => 'Segui dispositivo';

  @override
  String get quickAccess => 'Accesso rapido';

  @override
  String get askAi => 'Chiedi all\'AI';

  @override
  String get dailyHoroscope => 'Oroscopo del giorno';

  @override
  String get weeklyHoroscope => 'Oroscopo della settimana';

  @override
  String get bookConsultation => 'Prenota consulenza';

  @override
  String get myConsultations => 'Le mie consulenze';

  @override
  String get myPayments => 'I miei pagamenti';

  @override
  String get zodiacProfiles => 'Profili zodiacali';

  @override
  String get astrologyArticles => 'Articoli di astrologia';

  @override
  String get notifications => 'Notifiche';

  @override
  String get premium => 'Premium';

  @override
  String get languageSettings => 'Lingua';

  @override
  String get personalizedHoroscope => 'Oroscopo personalizzato';

  @override
  String get birthDate => 'Data di nascita';

  @override
  String get getHoroscope => 'Ottieni oroscopo';

  @override
  String get firstQuestionFree => 'Prima domanda gratuita';

  @override
  String get secondQuestionCosts => 'La seconda costa 10€';

  @override
  String get payToUnlock => 'Paga 10€ per un\'altra domanda';

  @override
  String get pay => 'Paga';

  @override
  String get noNotifications => 'Nessuna notifica';

  @override
  String get noContent => 'Nessun contenuto';

  @override
  String get loadMore => 'Carica altro';

  @override
  String get bookConsultationDesc => 'Prenota una consulenza';

  @override
  String get myConsultationsDesc => 'Consulenze passate e future';

  @override
  String get myPaymentsDesc => 'Cronologia pagamenti';

  @override
  String get upgradeToPremium => 'Passa a Premium';

  @override
  String get premiumBenefits => 'Domande AI illimitate e contenuti esclusivi.';

  @override
  String get subscribe => 'Abbonati';

  @override
  String get adminDashboard => 'Pannello admin';

  @override
  String get coursesList => 'Corsi';

  @override
  String get booksList => 'Libri';

  @override
  String get consultationBooked => 'Consulenza prenotata';

  @override
  String get letturaManoPoint1 =>
      'Osservazione della mano come elemento-frequenza (terra, fuoco, acqua, aria)';

  @override
  String get letturaManoPoint2 =>
      'Analisi tramite la combinazione dei segni principali';

  @override
  String get letturaManoPoint3 => 'Lettura dei segni e dei monti del palmo';

  @override
  String get letturaManoPoint4 => 'Risposte su talenti e predisposizioni';

  @override
  String get letturaElementoTitle =>
      'Lettura dell\'Elemento (traccia d\'anima)';

  @override
  String get letturaElementoSubtitle => 'Origine d\'anima e missione evolutiva';

  @override
  String get letturaElementoDescription =>
      'Elemento: riconosce la nostra origine d\'anima e la missione evolutiva attraverso gli elementi alchemici e le tracce celesti';

  @override
  String get letturaElementoWhatIncludesTitle =>
      'Cosa include questa consulenza:';

  @override
  String get letturaElementoPoint1 => 'Elementi alchemici e loro influenza';

  @override
  String get letturaElementoPoint2 => 'Tracce verso la missione personale';

  @override
  String get send => 'Invia';

  @override
  String get typeMessage => 'Scrivi un messaggio...';
}
