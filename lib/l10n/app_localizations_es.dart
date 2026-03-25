// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Astro Con Murena';

  @override
  String get home => 'Inicio';

  @override
  String get settings => 'Ajustes';

  @override
  String get profile => 'Perfil';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get register => 'Registrarse';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get name => 'Nombre';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get signInWithGoogle => 'Iniciar sesión con Google';

  @override
  String get forgotPassword => '¿Olvidaste la contraseña?';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get passwordResetEmailSent => 'Correo de restablecimiento enviado';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get theme => 'Tema';

  @override
  String get chooseAppTheme => 'Elige el tema de la app';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get system => 'Sistema';

  @override
  String get astrology => 'Astrología';

  @override
  String get aiQuestions => 'Preguntas IA';

  @override
  String get consultations => 'Consultas';

  @override
  String get chat => 'Chat';

  @override
  String get payments => 'Pagos';

  @override
  String get courses => 'Cursos';

  @override
  String get books => 'Libros';

  @override
  String get admin => 'Admin';

  @override
  String get retry => 'Reintentar';

  @override
  String pageNotFound(String uri) {
    return 'Página no encontrada: $uri';
  }

  @override
  String featureComingSoon(String title) {
    return 'Funcionalidad $title';
  }

  @override
  String get emailRequired => 'El correo es obligatorio';

  @override
  String get invalidEmailFormat => 'Formato de correo no válido';

  @override
  String fieldIsRequired(String fieldName) {
    return '$fieldName es obligatorio';
  }

  @override
  String fieldMinLength(String fieldName, int min) {
    return '$fieldName debe tener al menos $min caracteres';
  }

  @override
  String get language => 'Idioma';

  @override
  String get chooseLanguage => 'Elige el idioma de la app';

  @override
  String get languageFollowDevice => 'Seguir dispositivo';

  @override
  String get quickAccess => 'Acceso rápido';

  @override
  String get askAi => 'Preguntar a la IA';

  @override
  String get dailyHoroscope => 'Horóscopo diario';

  @override
  String get weeklyHoroscope => 'Horóscopo semanal';

  @override
  String get bookConsultation => 'Reservar consulta';

  @override
  String get myConsultations => 'Mis consultas';

  @override
  String get myPayments => 'Mis pagos';

  @override
  String get zodiacProfiles => 'Perfiles zodiacales';

  @override
  String get astrologyArticles => 'Artículos de astrología';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get premium => 'Premium';

  @override
  String get languageSettings => 'Idioma';

  @override
  String get personalizedHoroscope => 'Horóscopo personalizado';

  @override
  String get birthDate => 'Fecha de nacimiento';

  @override
  String get getHoroscope => 'Obtener horóscopo';

  @override
  String get firstQuestionFree => 'Primera pregunta gratis';

  @override
  String get secondQuestionCosts => 'La segunda cuesta 10€';

  @override
  String get payToUnlock => 'Paga 10€ para otra pregunta';

  @override
  String get pay => 'Pagar';

  @override
  String get noNotifications => 'Sin notificaciones';

  @override
  String get noContent => 'Sin contenido';

  @override
  String get loadMore => 'Cargar más';

  @override
  String get bookConsultationDesc => 'Reserva una consulta';

  @override
  String get myConsultationsDesc => 'Tus consultas pasadas y próximas';

  @override
  String get myPaymentsDesc => 'Historial de pagos';

  @override
  String get upgradeToPremium => 'Pasar a Premium';

  @override
  String get premiumBenefits =>
      'Preguntas IA ilimitadas y contenido exclusivo.';

  @override
  String get subscribe => 'Suscribirse';

  @override
  String get adminDashboard => 'Panel de administración';

  @override
  String get coursesList => 'Cursos';

  @override
  String get booksList => 'Libros';

  @override
  String get consultationBooked => 'Consulta reservada';

  @override
  String get letturaManoPoint1 =>
      'Observación de la mano como elemento-frecuencia (tierra, fuego, agua, aire)';

  @override
  String get letturaManoPoint2 =>
      'Análisis a través de la combinación de los signos principales';

  @override
  String get letturaManoPoint3 => 'Lectura de los signos y montes de la palma';

  @override
  String get letturaManoPoint4 =>
      'Respuestas sobre talentos y predisposiciones';

  @override
  String get letturaElementoTitle => 'Lectura del Elemento (huella del alma)';

  @override
  String get letturaElementoSubtitle => 'Origen del alma y misión evolutiva';

  @override
  String get letturaElementoDescription =>
      'Elemento: reconoce nuestro origen del alma y la misión evolutiva a través de los elementos alquímicos y las huellas celestes';

  @override
  String get letturaElementoWhatIncludesTitle => 'Qué incluye esta consulta:';

  @override
  String get letturaElementoPoint1 => 'Elementos alquímicos y su influencia';

  @override
  String get letturaElementoPoint2 => 'Huellas hacia la misión personal';

  @override
  String get send => 'Enviar';

  @override
  String get typeMessage => 'Escribe un mensaje...';
}
