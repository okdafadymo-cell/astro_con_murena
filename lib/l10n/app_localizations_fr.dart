// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Astro Con Murena';

  @override
  String get home => 'Accueil';

  @override
  String get settings => 'Paramètres';

  @override
  String get profile => 'Profil';

  @override
  String get login => 'Connexion';

  @override
  String get register => 'S\'inscrire';

  @override
  String get logout => 'Déconnexion';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get name => 'Nom';

  @override
  String get signIn => 'Connexion';

  @override
  String get signInWithGoogle => 'Se connecter avec Google';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get passwordResetEmailSent => 'E-mail de réinitialisation envoyé';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get theme => 'Thème';

  @override
  String get chooseAppTheme => 'Choisir le thème de l\'app';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get system => 'Système';

  @override
  String get astrology => 'Astrologie';

  @override
  String get aiQuestions => 'Questions IA';

  @override
  String get consultations => 'Consultations';

  @override
  String get chat => 'Chat';

  @override
  String get payments => 'Paiements';

  @override
  String get courses => 'Cours';

  @override
  String get books => 'Livres';

  @override
  String get admin => 'Admin';

  @override
  String get retry => 'Réessayer';

  @override
  String pageNotFound(String uri) {
    return 'Page introuvable : $uri';
  }

  @override
  String featureComingSoon(String title) {
    return 'Fonctionnalité $title';
  }

  @override
  String get emailRequired => 'L\'e-mail est requis';

  @override
  String get invalidEmailFormat => 'Format d\'e-mail invalide';

  @override
  String fieldIsRequired(String fieldName) {
    return '$fieldName est requis';
  }

  @override
  String fieldMinLength(String fieldName, int min) {
    return '$fieldName doit contenir au moins $min caractères';
  }

  @override
  String get language => 'Langue';

  @override
  String get chooseLanguage => 'Choisir la langue de l\'app';

  @override
  String get languageFollowDevice => 'Suivre l\'appareil';

  @override
  String get quickAccess => 'Accès rapide';

  @override
  String get askAi => 'Demander à l\'IA';

  @override
  String get dailyHoroscope => 'Horoscope du jour';

  @override
  String get weeklyHoroscope => 'Horoscope de la semaine';

  @override
  String get bookConsultation => 'Réserver une consultation';

  @override
  String get myConsultations => 'Mes consultations';

  @override
  String get myPayments => 'Mes paiements';

  @override
  String get zodiacProfiles => 'Profils zodiacaux';

  @override
  String get astrologyArticles => 'Articles d\'astrologie';

  @override
  String get notifications => 'Notifications';

  @override
  String get premium => 'Premium';

  @override
  String get languageSettings => 'Langue';

  @override
  String get personalizedHoroscope => 'Horoscope personnalisé';

  @override
  String get birthDate => 'Date de naissance';

  @override
  String get getHoroscope => 'Obtenir l\'horoscope';

  @override
  String get firstQuestionFree => 'Première question gratuite';

  @override
  String get secondQuestionCosts => 'La deuxième coûte 10€';

  @override
  String get payToUnlock => 'Payez 10€ pour une autre question';

  @override
  String get pay => 'Payer';

  @override
  String get noNotifications => 'Aucune notification';

  @override
  String get noContent => 'Pas encore de contenu';

  @override
  String get loadMore => 'Charger plus';

  @override
  String get bookConsultationDesc => 'Réserver une consultation';

  @override
  String get myConsultationsDesc => 'Vos consultations passées et à venir';

  @override
  String get myPaymentsDesc => 'Historique des paiements';

  @override
  String get upgradeToPremium => 'Passer à Premium';

  @override
  String get premiumBenefits => 'Questions IA illimitées et contenu exclusif.';

  @override
  String get subscribe => 'S\'abonner';

  @override
  String get adminDashboard => 'Tableau de bord admin';

  @override
  String get coursesList => 'Cours';

  @override
  String get booksList => 'Livres';

  @override
  String get consultationBooked => 'Consultation réservée';

  @override
  String get letturaManoPoint1 =>
      'Observation de la main comme élément-fréquence (terre, feu, eau, air)';

  @override
  String get letturaManoPoint2 =>
      'Analyse par la combinaison des signes principaux';

  @override
  String get letturaManoPoint3 => 'Lecture des signes et des monts de la paume';

  @override
  String get letturaManoPoint4 => 'Réponses sur les talents et prédispositions';

  @override
  String get letturaElementoTitle => 'Lecture de l\'Élément (trace d\'âme)';

  @override
  String get letturaElementoSubtitle =>
      'Origine de l\'âme et mission évolutive';

  @override
  String get letturaElementoDescription =>
      'Élément: reconnaît notre origine d\'âme et la mission évolutive à travers les éléments alchimiques et les traces célestes';

  @override
  String get letturaElementoWhatIncludesTitle =>
      'Ce que comprend cette consultation:';

  @override
  String get letturaElementoPoint1 => 'Éléments alchimiques et leur influence';

  @override
  String get letturaElementoPoint2 => 'Traces vers la mission personnelle';

  @override
  String get send => 'Envoyer';

  @override
  String get typeMessage => 'Écrire un message...';
}
