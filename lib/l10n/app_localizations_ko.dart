// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Astro Con Murena';

  @override
  String get home => '홈';

  @override
  String get settings => '설정';

  @override
  String get profile => '프로필';

  @override
  String get login => '로그인';

  @override
  String get register => '가입';

  @override
  String get logout => '로그아웃';

  @override
  String get email => '이메일';

  @override
  String get password => '비밀번호';

  @override
  String get confirmPassword => '비밀번호 확인';

  @override
  String get name => '이름';

  @override
  String get signIn => '로그인';

  @override
  String get signInWithGoogle => 'Google로 로그인';

  @override
  String get forgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get createAccount => '계정 만들기';

  @override
  String get passwordResetEmailSent => '비밀번호 재설정 이메일을 보냈습니다';

  @override
  String get passwordsDoNotMatch => '비밀번호가 일치하지 않습니다';

  @override
  String get theme => '테마';

  @override
  String get chooseAppTheme => '앱 테마 선택';

  @override
  String get light => '라이트';

  @override
  String get dark => '다크';

  @override
  String get system => '시스템';

  @override
  String get astrology => '점성술';

  @override
  String get aiQuestions => 'AI 질문';

  @override
  String get consultations => '상담';

  @override
  String get chat => '채팅';

  @override
  String get payments => '결제';

  @override
  String get courses => '강좌';

  @override
  String get books => '도서';

  @override
  String get admin => '관리';

  @override
  String get retry => '다시 시도';

  @override
  String pageNotFound(String uri) {
    return '페이지를 찾을 수 없습니다: $uri';
  }

  @override
  String featureComingSoon(String title) {
    return '$title 기능';
  }

  @override
  String get emailRequired => '이메일은 필수입니다';

  @override
  String get invalidEmailFormat => '잘못된 이메일 형식입니다';

  @override
  String fieldIsRequired(String fieldName) {
    return '$fieldName(은)는 필수입니다';
  }

  @override
  String fieldMinLength(String fieldName, int min) {
    return '$fieldName(은)는 최소 $min자 이상이어야 합니다';
  }

  @override
  String get language => '언어';

  @override
  String get chooseLanguage => '앱 언어 선택';

  @override
  String get languageFollowDevice => '기기 따르기';

  @override
  String get quickAccess => '빠른 접근';

  @override
  String get askAi => 'AI에게 질문';

  @override
  String get dailyHoroscope => '오늘의 운세';

  @override
  String get weeklyHoroscope => '주간 운세';

  @override
  String get bookConsultation => '상담 예약';

  @override
  String get myConsultations => '내 상담';

  @override
  String get myPayments => '결제 내역';

  @override
  String get zodiacProfiles => '별자리 프로필';

  @override
  String get astrologyArticles => '점성술 기사';

  @override
  String get notifications => '알림';

  @override
  String get premium => '프리미엄';

  @override
  String get languageSettings => '언어';

  @override
  String get personalizedHoroscope => '맞춤 운세';

  @override
  String get birthDate => '생년월일';

  @override
  String get getHoroscope => '운세 보기';

  @override
  String get firstQuestionFree => '첫 질문 무료';

  @override
  String get secondQuestionCosts => '두 번째 10€';

  @override
  String get payToUnlock => '10€ 결제 후 추가 질문';

  @override
  String get pay => '결제';

  @override
  String get noNotifications => '알림 없음';

  @override
  String get noContent => '콘텐츠 없음';

  @override
  String get loadMore => '더 보기';

  @override
  String get bookConsultationDesc => '점성가 상담 예약';

  @override
  String get myConsultationsDesc => '과거 및 예정 상담';

  @override
  String get myPaymentsDesc => '결제 내역';

  @override
  String get upgradeToPremium => '프리미엄 업그레이드';

  @override
  String get premiumBenefits => '무제한 AI 질문 및 독점 콘텐츠.';

  @override
  String get subscribe => '구독';

  @override
  String get adminDashboard => '관리자 대시보드';

  @override
  String get coursesList => '강좌';

  @override
  String get booksList => '도서';

  @override
  String get consultationBooked => '상담 예약됨';

  @override
  String get letturaManoPoint1 => '원소-주파수로서의 손 관찰 (땅, 불, 물, 공기)';

  @override
  String get letturaManoPoint2 => '주요 표시의 조합을 통한 분석';

  @override
  String get letturaManoPoint3 => '손금과 손의 구릉 읽기';

  @override
  String get letturaManoPoint4 => '재능과 소질에 대한 답변';

  @override
  String get letturaElementoTitle => '원소 리딩 (영혼의 길)';

  @override
  String get letturaElementoSubtitle => '영혼의 기원과 진화적 사명';

  @override
  String get letturaElementoDescription =>
      '원소: 연금술적 원소와 천상의 흔적을 통해 우리의 영혼 기원과 진화적 사명을 인식합니다';

  @override
  String get letturaElementoWhatIncludesTitle => '이 상담에 포함된 내용:';

  @override
  String get letturaElementoPoint1 => '연금술적 원소와 그 영향';

  @override
  String get letturaElementoPoint2 => '개인적 사명을 향한 흔적';

  @override
  String get send => '보내기';

  @override
  String get typeMessage => '메시지 입력...';
}
