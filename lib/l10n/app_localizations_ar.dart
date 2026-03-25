// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'أسترو كون مورينا';

  @override
  String get home => 'الرئيسية';

  @override
  String get settings => 'الإعدادات';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get register => 'التسجيل';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get name => 'الاسم';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signInWithGoogle => 'تسجيل الدخول عبر Google';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get passwordResetEmailSent => 'تم إرسال بريد إعادة تعيين كلمة المرور';

  @override
  String get passwordsDoNotMatch => 'كلمات المرور غير متطابقة';

  @override
  String get theme => 'المظهر';

  @override
  String get chooseAppTheme => 'اختر مظهر التطبيق';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get system => 'النظام';

  @override
  String get astrology => 'علم التنجيم';

  @override
  String get aiQuestions => 'أسئلة الذكاء الاصطناعي';

  @override
  String get consultations => 'الاستشارات';

  @override
  String get chat => 'الدردشة';

  @override
  String get payments => 'المدفوعات';

  @override
  String get courses => 'الدورات';

  @override
  String get books => 'الكتب';

  @override
  String get admin => 'الإدارة';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String pageNotFound(String uri) {
    return 'الصفحة غير موجودة: $uri';
  }

  @override
  String featureComingSoon(String title) {
    return 'ميزة $title';
  }

  @override
  String get emailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get invalidEmailFormat => 'تنسيق البريد الإلكتروني غير صالح';

  @override
  String fieldIsRequired(String fieldName) {
    return '$fieldName مطلوب';
  }

  @override
  String fieldMinLength(String fieldName, int min) {
    return 'يجب أن يكون $fieldName على الأقل $min أحرف';
  }

  @override
  String get language => 'اللغة';

  @override
  String get chooseLanguage => 'اختر لغة التطبيق';

  @override
  String get languageFollowDevice => 'حسب الجهاز';

  @override
  String get quickAccess => 'وصول سريع';

  @override
  String get askAi => 'اسأل الذكاء الاصطناعي';

  @override
  String get dailyHoroscope => 'برجك اليوم';

  @override
  String get weeklyHoroscope => 'برجك الأسبوعي';

  @override
  String get bookConsultation => 'حجز استشارة';

  @override
  String get myConsultations => 'استشاراتي';

  @override
  String get myPayments => 'مدفوعاتي';

  @override
  String get zodiacProfiles => 'بروج';

  @override
  String get astrologyArticles => 'مقالات التنجيم';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get premium => 'بريميوم';

  @override
  String get languageSettings => 'اللغة';

  @override
  String get personalizedHoroscope => 'برجك الشخصي';

  @override
  String get birthDate => 'تاريخ الميلاد';

  @override
  String get getHoroscope => 'احصل على برجك';

  @override
  String get firstQuestionFree => 'السؤال الأول مجاني';

  @override
  String get secondQuestionCosts => 'السؤال الثاني 10€';

  @override
  String get payToUnlock => 'ادفع 10€ لسؤال آخر';

  @override
  String get pay => 'ادفع';

  @override
  String get noNotifications => 'لا إشعارات';

  @override
  String get noContent => 'لا محتوى بعد';

  @override
  String get loadMore => 'المزيد';

  @override
  String get bookConsultationDesc => 'احجز استشارة مع المنجمين';

  @override
  String get myConsultationsDesc => 'استشاراتك القادمة والسابقة';

  @override
  String get myPaymentsDesc => 'سجل المدفوعات';

  @override
  String get upgradeToPremium => 'ترقية إلى بريميوم';

  @override
  String get premiumBenefits => 'أسئلة AI غير محدودة ومحتوى حصري.';

  @override
  String get subscribe => 'اشترك';

  @override
  String get adminDashboard => 'لوحة الإدارة';

  @override
  String get coursesList => 'الدورات';

  @override
  String get booksList => 'الكتب';

  @override
  String get consultationBooked => 'تم حجز الاستشارة';

  @override
  String get letturaManoPoint1 =>
      'مراقبة اليد كعنصر-تردد (أرض، نار، ماء، هواء)';

  @override
  String get letturaManoPoint2 => 'تحليل من خلال مزيج العلامات الرئيسية';

  @override
  String get letturaManoPoint3 => 'قراءة علامات وتلال راحة اليد';

  @override
  String get letturaManoPoint4 => 'إجابات حول المواهب والميول';

  @override
  String get letturaElementoTitle => 'قراءة العنصر (مسار الروح)';

  @override
  String get letturaElementoSubtitle => 'أصل الروح والمهمة التطورية';

  @override
  String get letturaElementoDescription =>
      'العنصر: يتعرف على أصل روحنا والمهمة التطورية من خلال العناصر الكيميائية والآثار السماوية';

  @override
  String get letturaElementoWhatIncludesTitle => 'ما تتضمنه هذه الاستشارة:';

  @override
  String get letturaElementoPoint1 => 'العناصر الكيميائية وتأثيرها';

  @override
  String get letturaElementoPoint2 => 'آثار نحو المهمة الشخصية';

  @override
  String get send => 'إرسال';

  @override
  String get typeMessage => 'اكتب رسالة...';
}
