// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Astro Con Murena';

  @override
  String get home => 'Início';

  @override
  String get settings => 'Configurações';

  @override
  String get profile => 'Perfil';

  @override
  String get login => 'Entrar';

  @override
  String get register => 'Registrar';

  @override
  String get logout => 'Sair';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Senha';

  @override
  String get confirmPassword => 'Confirmar senha';

  @override
  String get name => 'Nome';

  @override
  String get signIn => 'Entrar';

  @override
  String get signInWithGoogle => 'Entrar com Google';

  @override
  String get forgotPassword => 'Esqueceu a senha?';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get passwordResetEmailSent => 'E-mail de redefinição de senha enviado';

  @override
  String get passwordsDoNotMatch => 'As senhas não coincidem';

  @override
  String get theme => 'Tema';

  @override
  String get chooseAppTheme => 'Escolher o tema do app';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get system => 'Sistema';

  @override
  String get astrology => 'Astrologia';

  @override
  String get aiQuestions => 'Perguntas IA';

  @override
  String get consultations => 'Consultas';

  @override
  String get chat => 'Chat';

  @override
  String get payments => 'Pagamentos';

  @override
  String get courses => 'Cursos';

  @override
  String get books => 'Livros';

  @override
  String get admin => 'Admin';

  @override
  String get retry => 'Tentar novamente';

  @override
  String pageNotFound(String uri) {
    return 'Página não encontrada: $uri';
  }

  @override
  String featureComingSoon(String title) {
    return 'Funcionalidade $title';
  }

  @override
  String get emailRequired => 'O e-mail é obrigatório';

  @override
  String get invalidEmailFormat => 'Formato de e-mail inválido';

  @override
  String fieldIsRequired(String fieldName) {
    return '$fieldName é obrigatório';
  }

  @override
  String fieldMinLength(String fieldName, int min) {
    return '$fieldName deve ter pelo menos $min caracteres';
  }

  @override
  String get language => 'Idioma';

  @override
  String get chooseLanguage => 'Escolher o idioma do app';

  @override
  String get languageFollowDevice => 'Seguir dispositivo';

  @override
  String get quickAccess => 'Acesso rápido';

  @override
  String get askAi => 'Perguntar à IA';

  @override
  String get dailyHoroscope => 'Horóscopo do dia';

  @override
  String get weeklyHoroscope => 'Horóscopo da semana';

  @override
  String get bookConsultation => 'Marcar consulta';

  @override
  String get myConsultations => 'Minhas consultas';

  @override
  String get myPayments => 'Meus pagamentos';

  @override
  String get zodiacProfiles => 'Perfis zodiacais';

  @override
  String get astrologyArticles => 'Artigos de astrologia';

  @override
  String get notifications => 'Notificações';

  @override
  String get premium => 'Premium';

  @override
  String get languageSettings => 'Idioma';

  @override
  String get personalizedHoroscope => 'Horóscopo personalizado';

  @override
  String get birthDate => 'Data de nascimento';

  @override
  String get getHoroscope => 'Obter horóscopo';

  @override
  String get firstQuestionFree => 'Primeira pergunta grátis';

  @override
  String get secondQuestionCosts => 'A segunda custa 10€';

  @override
  String get payToUnlock => 'Pague 10€ para outra pergunta';

  @override
  String get pay => 'Pagar';

  @override
  String get noNotifications => 'Sem notificações';

  @override
  String get noContent => 'Sem conteúdo';

  @override
  String get loadMore => 'Carregar mais';

  @override
  String get bookConsultationDesc => 'Marque uma consulta';

  @override
  String get myConsultationsDesc => 'Suas consultas passadas e futuras';

  @override
  String get myPaymentsDesc => 'Histórico de pagamentos';

  @override
  String get upgradeToPremium => 'Passar para Premium';

  @override
  String get premiumBenefits => 'Perguntas IA ilimitadas e conteúdo exclusivo.';

  @override
  String get subscribe => 'Assinar';

  @override
  String get adminDashboard => 'Painel admin';

  @override
  String get coursesList => 'Cursos';

  @override
  String get booksList => 'Livros';

  @override
  String get consultationBooked => 'Consulta agendada';

  @override
  String get letturaManoPoint1 =>
      'Observação da mão como elemento-frequência (terra, fogo, água, ar)';

  @override
  String get letturaManoPoint2 =>
      'Análise através da combinação dos sinais principais';

  @override
  String get letturaManoPoint3 => 'Leitura dos sinais e montes da palma';

  @override
  String get letturaManoPoint4 => 'Respostas sobre talentos e predisposições';

  @override
  String get letturaElementoTitle => 'Leitura do Elemento (rastro da alma)';

  @override
  String get letturaElementoSubtitle => 'Origem da alma e missão evolutiva';

  @override
  String get letturaElementoDescription =>
      'Elemento: reconhece nossa origem da alma e a missão evolutiva através dos elementos alquímicos e rastros celestes';

  @override
  String get letturaElementoWhatIncludesTitle => 'O que inclui esta consulta:';

  @override
  String get letturaElementoPoint1 => 'Elementos alquímicos e sua influência';

  @override
  String get letturaElementoPoint2 => 'Rastros em direção à missão pessoal';

  @override
  String get send => 'Enviar';

  @override
  String get typeMessage => 'Digite uma mensagem...';
}
