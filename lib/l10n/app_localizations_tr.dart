// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get streak => 'Seri';

  @override
  String get profile => 'Profil';

  @override
  String get progress => 'İlerleme';

  @override
  String get learn => 'Öğren';

  @override
  String get logout => 'Çıkış yap';

  @override
  String get hearts => 'Kalpler';

  @override
  String get games => 'Oyunlar';

  @override
  String get chooseAvatar => 'Avatarını seç';

  @override
  String get home => 'Ana sayfa';

  @override
  String get settings => 'AYARLAR';

  @override
  String get currentLevel => 'Mevcut seviye';

  @override
  String get changeAvatar => 'Avatarı değiştir';

  @override
  String get nativeLanguage => 'Uygulama dili';

  @override
  String get welcomeTitle3 => 'Eğlenerek öğren.';

  @override
  String get welcomeBadge3 => 'OYNA VE GELİŞ';

  @override
  String get welcomeSubtitle2 =>
      'Kelime dağarcığını geliştir, dil bilgisini öğren ve telaffuzunu iyileştir.';

  @override
  String get welcomeBadge1 => 'FluIngua İLE ÖĞREN';

  @override
  String get welcomeTitle2 => 'Oku, dinle ve ustalaş.';

  @override
  String get welcomeNext => 'İleri';

  @override
  String get welcomeStart => 'Başla';

  @override
  String get welcomeSubtitle3 =>
      'Tekrar için mini oyunlar, devam ettirilecek seriler ve kazanılacak XP.';

  @override
  String get welcomeBadge2 => 'KENDİ TEMPOYLA ÖĞREN';

  @override
  String get welcomeSubtitle1 =>
      'Günlük hayatına uyum sağlayan kısa dersler, eğlenceli alıştırmalar ve gerçek ilerleme.';

  @override
  String get welcomeTitle1 => 'Öğren. Oyna. Geliş.';

  @override
  String get loginBadge => 'TEKRAR HOŞ GELDİN!';

  @override
  String get loginTitle => 'Seni tekrar görmek güzel';

  @override
  String get loginSubtitle => 'Kaldığın yerden devam et.';

  @override
  String get emailLabel => 'E-posta adresi';

  @override
  String get emailHint => 'E-posta adresin';

  @override
  String get passwordLabel => 'Şifre';

  @override
  String get passwordHint => 'En az 8 karakter';

  @override
  String get forgotPassword => 'Şifreni mi unuttun?';

  @override
  String get loginButton => 'Giriş yap';

  @override
  String get noAccount => 'Henüz hesabın yok mu?';

  @override
  String get signupLink => 'Kaydol';

  @override
  String get errorLabel => 'Hata';

  @override
  String get resetEmailPrompt => 'E-posta adresini girip tekrar dene.';

  @override
  String get resetEmailSent => 'Şifre sıfırlama e-postası gönderildi.';

  @override
  String profileLoadError(String error) {
    return 'Profil yüklenirken hata: $error';
  }

  @override
  String get learner => 'Öğrenci';

  @override
  String get level => 'Seviye';

  @override
  String get record => 'Rekor';

  @override
  String get wordsMastered => 'Öğrenilen kelimeler';

  @override
  String get rewards => 'Ödüller';

  @override
  String get noBadges => 'Rozetlerin kilidini açmak için XP kazan!';

  @override
  String get darkMode => 'Karanlık mod (beta)';

  @override
  String get soundTitle => 'Ses ve telaffuz';

  @override
  String get soundSubtitle => 'Kelimeleri otomatik seslendir';

  @override
  String dailyReminder(String time) {
    return 'Günlük hatırlatıcı ($time)';
  }

  @override
  String get reminderTime => 'Hatırlatma saati';

  @override
  String get reminderError =>
      'Hatırlatıcı ayarlanamadı. Bildirimlere izin verildiğini kontrol et.';

  @override
  String get rescheduleError => 'Hatırlatıcı yeniden ayarlanamadı.';

  @override
  String get downloadedAudio => 'İndirilen sesler';

  @override
  String audioSize(String size) {
    return 'Cihazda $size KB';
  }

  @override
  String get clear => 'Temizle';

  @override
  String get tracking => 'Öğrenme takibim';

  @override
  String get trackingSubtitle => 'Puanlar, çalışma süresi ve ilerleme';

  @override
  String get account => 'Hesap';

  @override
  String get accountDetails => 'Hesap bilgileri';

  @override
  String get changePassword => 'Şifreyi değiştir';

  @override
  String get privacyData => 'Gizlilik ve veriler';

  @override
  String get hello => 'MERHABA 👋';

  @override
  String get dashSubtitle => 'Bugün İngilizceni geliştirmeye hazır mısın?';

  @override
  String get yourLevel => 'MEVCUT SEVİYEN';

  @override
  String get notSet => 'Belirlenmedi';

  @override
  String get keepGoing => 'Sonraki seviyeye ulaşmak için öğrenmeye devam et!';

  @override
  String get yourStats => 'İSTATİSTİKLERİN';

  @override
  String days(String count) {
    return '$count gün';
  }

  @override
  String get studyToday => 'Bugünkü çalışma süresi';

  @override
  String get continuePath => 'YOLUNA DEVAM ET';

  @override
  String get nextLessonQ => 'Sıradaki derse hazır mısın?';

  @override
  String get exploreUnits => 'Ünitelerini keşfet ve İngilizceni geliştir.';

  @override
  String get startLearning => 'Öğrenmeye başla';

  @override
  String get notSignedIn => 'Oturum açılmadı.';

  @override
  String get pathTitle => 'ÖĞRENME YOLUN';

  @override
  String get learnSubtitle => 'İngilizce yolculuğuna devam et.';

  @override
  String levelNow(String level) {
    return 'Mevcut seviyen: $level';
  }

  @override
  String loadError(String error) {
    return 'Hata: $error';
  }

  @override
  String get noLevels => 'Seviye bulunamadı.';

  @override
  String get levelLocked => 'Bu seviye kilitli. Önce öncekini bitir.';

  @override
  String get yourLevelBadge => 'SEVİYEN';
}
