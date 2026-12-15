// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get streak => 'سلسلة الأيام';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get progress => 'التقدم';

  @override
  String get learn => 'التعلم';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get hearts => 'القلوب';

  @override
  String get games => 'الألعاب';

  @override
  String get chooseAvatar => 'اختر صورتك الرمزية';

  @override
  String get home => 'الرئيسية';

  @override
  String get settings => 'الإعدادات';

  @override
  String get currentLevel => 'المستوى الحالي';

  @override
  String get changeAvatar => 'تغيير الصورة الرمزية';

  @override
  String get nativeLanguage => 'لغة التطبيق';

  @override
  String get welcomeTitle3 => 'تعلّم واستمتع.';

  @override
  String get welcomeBadge3 => 'العب وتقدّم';

  @override
  String get welcomeSubtitle2 =>
      'طوّر مفرداتك وأتقن القواعد وحسّن نطقك من خلال دروس تفاعلية.';

  @override
  String get welcomeBadge1 => 'تعلّم مع FluIngua';

  @override
  String get welcomeTitle2 => 'اقرأ، استمع وأتقن.';

  @override
  String get welcomeNext => 'التالي';

  @override
  String get welcomeStart => 'ابدأ';

  @override
  String get welcomeSubtitle3 =>
      'ألعاب قصيرة للمراجعة، وسلاسل يومية للحفاظ على تقدمك، ونقاط XP لجمعها.';

  @override
  String get welcomeBadge2 => 'تعلّم حسب وتيرتك';

  @override
  String get welcomeSubtitle1 =>
      'دروس قصيرة وتمارين ممتعة وتقدّم حقيقي يناسب حياتك اليومية.';

  @override
  String get welcomeTitle1 => 'تعلّم. العب. تقدّم.';

  @override
  String get loginBadge => 'مرحباً بعودتك!';

  @override
  String get loginTitle => 'سعداء برؤيتك مجدداً';

  @override
  String get loginSubtitle => 'تابع من حيث توقفت.';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get emailHint => 'أدخل بريدك الإلكتروني';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get passwordHint => '8 أحرف على الأقل';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get noAccount => 'ليس لديك حساب؟';

  @override
  String get signupLink => 'إنشاء حساب';

  @override
  String get errorLabel => 'خطأ';

  @override
  String get resetEmailPrompt => 'أدخل بريدك الإلكتروني ثم حاول مجدداً.';

  @override
  String get resetEmailSent => 'تم إرسال رسالة إعادة تعيين كلمة المرور.';

  @override
  String profileLoadError(String error) {
    return 'خطأ في تحميل الملف الشخصي: $error';
  }

  @override
  String get learner => 'متعلّم';

  @override
  String get level => 'المستوى';

  @override
  String get record => 'أفضل سلسلة';

  @override
  String get wordsMastered => 'الكلمات المتقنة';

  @override
  String get rewards => 'المكافآت';

  @override
  String get noBadges => 'اكسب XP لفتح الشارات!';

  @override
  String get darkMode => 'الوضع الداكن (تجريبي)';

  @override
  String get soundTitle => 'الصوت والنطق';

  @override
  String get soundSubtitle => 'تشغيل صوت الكلمات تلقائيًا';

  @override
  String dailyReminder(String time) {
    return 'التذكير اليومي ($time)';
  }

  @override
  String get reminderTime => 'وقت التذكير';

  @override
  String get reminderError => 'تعذّر ضبط التذكير. تأكد من السماح بالإشعارات.';

  @override
  String get rescheduleError => 'تعذّرت إعادة ضبط التذكير.';

  @override
  String get downloadedAudio => 'الصوتيات المنزّلة';

  @override
  String audioSize(String size) {
    return '$size كيلوبايت على الجهاز';
  }

  @override
  String get clear => 'مسح';

  @override
  String get tracking => 'متابعة تعلّمي';

  @override
  String get trackingSubtitle => 'النتائج ووقت التعلّم والتقدّم';

  @override
  String get account => 'الحساب';

  @override
  String get accountDetails => 'تفاصيل الحساب';

  @override
  String get changePassword => 'تغيير كلمة المرور';

  @override
  String get privacyData => 'الخصوصية والبيانات';

  @override
  String get hello => 'مرحبًا 👋';

  @override
  String get dashSubtitle => 'هل أنت مستعد لتحسين إنجليزيتك اليوم؟';

  @override
  String get yourLevel => 'مستواك الحالي';

  @override
  String get notSet => 'غير محدد';

  @override
  String get keepGoing => 'واصل التعلّم لتبلغ المستوى التالي!';

  @override
  String get yourStats => 'إحصاءاتك';

  @override
  String days(String count) {
    return '$count يوم';
  }

  @override
  String get studyToday => 'وقت الدراسة اليوم';

  @override
  String get continuePath => 'واصل مسارك';

  @override
  String get nextLessonQ => 'هل أنت مستعد لدرسك التالي؟';

  @override
  String get exploreUnits => 'استكشف وحداتك وواصل تحسين إنجليزيتك.';

  @override
  String get startLearning => 'ابدأ التعلّم';

  @override
  String get notSignedIn => 'لم تسجّل الدخول.';

  @override
  String get pathTitle => 'مسارك';

  @override
  String get learnSubtitle => 'واصل رحلتك في الإنجليزية.';

  @override
  String levelNow(String level) {
    return 'مستواك الحالي: $level';
  }

  @override
  String loadError(String error) {
    return 'خطأ: $error';
  }

  @override
  String get noLevels => 'لم يتم العثور على أي مستوى.';

  @override
  String get levelLocked => 'هذا المستوى مقفل. أكمل السابق أولًا.';

  @override
  String get yourLevelBadge => 'مستواك';
}
