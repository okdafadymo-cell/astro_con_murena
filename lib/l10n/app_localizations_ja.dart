// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Astro Con Murena';

  @override
  String get home => 'ホーム';

  @override
  String get settings => '設定';

  @override
  String get profile => 'プロフィール';

  @override
  String get login => 'ログイン';

  @override
  String get register => '登録';

  @override
  String get logout => 'ログアウト';

  @override
  String get email => 'メールアドレス';

  @override
  String get password => 'パスワード';

  @override
  String get confirmPassword => 'パスワード確認';

  @override
  String get name => '名前';

  @override
  String get signIn => 'サインイン';

  @override
  String get signInWithGoogle => 'Googleでサインイン';

  @override
  String get forgotPassword => 'パスワードをお忘れですか？';

  @override
  String get createAccount => 'アカウント作成';

  @override
  String get passwordResetEmailSent => 'パスワードリセット用メールを送信しました';

  @override
  String get passwordsDoNotMatch => 'パスワードが一致しません';

  @override
  String get theme => 'テーマ';

  @override
  String get chooseAppTheme => 'アプリのテーマを選択';

  @override
  String get light => 'ライト';

  @override
  String get dark => 'ダーク';

  @override
  String get system => 'システム';

  @override
  String get astrology => '占星術';

  @override
  String get aiQuestions => 'AI質問';

  @override
  String get consultations => '相談';

  @override
  String get chat => 'チャット';

  @override
  String get payments => '支払い';

  @override
  String get courses => 'コース';

  @override
  String get books => '書籍';

  @override
  String get admin => '管理';

  @override
  String get retry => '再試行';

  @override
  String pageNotFound(String uri) {
    return 'ページが見つかりません: $uri';
  }

  @override
  String featureComingSoon(String title) {
    return '$title機能';
  }

  @override
  String get emailRequired => 'メールアドレスは必須です';

  @override
  String get invalidEmailFormat => 'メール形式が無効です';

  @override
  String fieldIsRequired(String fieldName) {
    return '$fieldNameは必須です';
  }

  @override
  String fieldMinLength(String fieldName, int min) {
    return '$fieldNameは$min文字以上である必要があります';
  }

  @override
  String get language => '言語';

  @override
  String get chooseLanguage => 'アプリの言語を選択';

  @override
  String get languageFollowDevice => 'デバイスに従う';

  @override
  String get quickAccess => 'クイックアクセス';

  @override
  String get askAi => 'AIに質問';

  @override
  String get dailyHoroscope => 'デイリーホロスコープ';

  @override
  String get weeklyHoroscope => '週間ホロスコープ';

  @override
  String get bookConsultation => '相談を予約';

  @override
  String get myConsultations => 'マイ相談';

  @override
  String get myPayments => '支払い履歴';

  @override
  String get zodiacProfiles => '星座プロフィール';

  @override
  String get astrologyArticles => '占星術記事';

  @override
  String get notifications => '通知';

  @override
  String get premium => 'プレミアム';

  @override
  String get languageSettings => '言語';

  @override
  String get personalizedHoroscope => 'パーソナライズホロスコープ';

  @override
  String get birthDate => '生年月日';

  @override
  String get getHoroscope => 'ホロスコープを取得';

  @override
  String get firstQuestionFree => '1問目無料';

  @override
  String get secondQuestionCosts => '2問目は10€';

  @override
  String get payToUnlock => '10€で追加質問';

  @override
  String get pay => '支払う';

  @override
  String get noNotifications => '通知なし';

  @override
  String get noContent => 'コンテンツがありません';

  @override
  String get loadMore => 'もっと見る';

  @override
  String get bookConsultationDesc => '占い師に相談を予約';

  @override
  String get myConsultationsDesc => '過去・今後の相談';

  @override
  String get myPaymentsDesc => '支払い履歴';

  @override
  String get upgradeToPremium => 'プレミアムにアップグレード';

  @override
  String get premiumBenefits => '無制限のAI質問と限定コンテンツ。';

  @override
  String get subscribe => '購読';

  @override
  String get adminDashboard => '管理ダッシュボード';

  @override
  String get coursesList => 'コース';

  @override
  String get booksList => '書籍';

  @override
  String get consultationBooked => '相談を予約しました';

  @override
  String get letturaManoPoint1 => '元素-周波数としての手の観察（地、火、水、風）';

  @override
  String get letturaManoPoint2 => '主要なサインの組み合わせによる分析';

  @override
  String get letturaManoPoint3 => '手相の線と丘の読み取り';

  @override
  String get letturaManoPoint4 => '才能と素質についての回答';

  @override
  String get letturaElementoTitle => '元素リーディング（魂の道）';

  @override
  String get letturaElementoSubtitle => '魂の起源と進化的使命';

  @override
  String get letturaElementoDescription =>
      '元素：錬金術的な元素と天空の痕跡を通じて、私たちの魂の起源と進化的使命を認識します';

  @override
  String get letturaElementoWhatIncludesTitle => 'この相談に含まれるもの：';

  @override
  String get letturaElementoPoint1 => '錬金術的元素とその影響';

  @override
  String get letturaElementoPoint2 => '個人的な使命への痕跡';

  @override
  String get send => '送信';

  @override
  String get typeMessage => 'メッセージを入力...';
}
