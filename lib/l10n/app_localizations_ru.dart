// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get streak => 'Серия';

  @override
  String get profile => 'Профиль';

  @override
  String get progress => 'Прогресс';

  @override
  String get learn => 'Обучение';

  @override
  String get logout => 'Выйти';

  @override
  String get hearts => 'Жизни';

  @override
  String get games => 'Игры';

  @override
  String get chooseAvatar => 'Выберите аватар';

  @override
  String get home => 'Главная';

  @override
  String get settings => 'НАСТРОЙКИ';

  @override
  String get currentLevel => 'Текущий уровень';

  @override
  String get changeAvatar => 'Изменить аватар';

  @override
  String get nativeLanguage => 'Язык приложения';

  @override
  String get welcomeTitle3 => 'Учись с удовольствием.';

  @override
  String get welcomeBadge3 => 'ИГРАЙ И РАЗВИВАЙСЯ';

  @override
  String get welcomeSubtitle2 =>
      'Пополняй словарный запас, изучай грамматику и улучшай произношение.';

  @override
  String get welcomeBadge1 => 'УЧИСЬ С FluIngua';

  @override
  String get welcomeTitle2 => 'Читай, слушай и осваивай.';

  @override
  String get welcomeNext => 'Далее';

  @override
  String get welcomeStart => 'Начать';

  @override
  String get welcomeSubtitle3 =>
      'Мини-игры для повторения, серии занятий и очки XP.';

  @override
  String get welcomeBadge2 => 'УЧИСЬ В СВОЁМ ТЕМПЕ';

  @override
  String get welcomeSubtitle1 =>
      'Короткие уроки, увлекательные упражнения и реальные результаты каждый день.';

  @override
  String get welcomeTitle1 => 'Учись. Играй. Развивайся.';

  @override
  String get loginBadge => 'С ВОЗВРАЩЕНИЕМ!';

  @override
  String get loginTitle => 'Рады снова тебя видеть';

  @override
  String get loginSubtitle => 'Продолжай с того места, где остановился.';

  @override
  String get emailLabel => 'Электронная почта';

  @override
  String get emailHint => 'Твой адрес электронной почты';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get passwordHint => 'Не менее 8 символов';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get loginButton => 'Войти';

  @override
  String get noAccount => 'Ещё нет аккаунта?';

  @override
  String get signupLink => 'Зарегистрироваться';

  @override
  String get errorLabel => 'Ошибка';

  @override
  String get resetEmailPrompt =>
      'Введи адрес электронной почты и попробуй снова.';

  @override
  String get resetEmailSent => 'Письмо для сброса пароля отправлено.';

  @override
  String profileLoadError(String error) {
    return 'Ошибка загрузки профиля: $error';
  }

  @override
  String get learner => 'Ученик';

  @override
  String get level => 'Уровень';

  @override
  String get record => 'Рекорд';

  @override
  String get wordsMastered => 'Выученные слова';

  @override
  String get rewards => 'Награды';

  @override
  String get noBadges => 'Зарабатывайте XP, чтобы открывать значки!';

  @override
  String get darkMode => 'Тёмная тема (бета)';

  @override
  String get soundTitle => 'Звук и произношение';

  @override
  String get soundSubtitle => 'Автоматически озвучивать слова';

  @override
  String dailyReminder(String time) {
    return 'Ежедневное напоминание ($time)';
  }

  @override
  String get reminderTime => 'Время напоминания';

  @override
  String get reminderError =>
      'Не удалось настроить напоминание. Проверьте, разрешены ли уведомления.';

  @override
  String get rescheduleError => 'Не удалось перенести напоминание.';

  @override
  String get downloadedAudio => 'Загруженные аудио';

  @override
  String audioSize(String size) {
    return '$size КБ на устройстве';
  }

  @override
  String get clear => 'Очистить';

  @override
  String get tracking => 'Мои успехи в учёбе';

  @override
  String get trackingSubtitle => 'Баллы, время занятий и прогресс';

  @override
  String get account => 'Аккаунт';

  @override
  String get accountDetails => 'Данные аккаунта';

  @override
  String get changePassword => 'Изменить пароль';

  @override
  String get privacyData => 'Конфиденциальность и данные';

  @override
  String get hello => 'ПРИВЕТ 👋';

  @override
  String get dashSubtitle => 'Готовы улучшить свой английский сегодня?';

  @override
  String get yourLevel => 'ВАШ УРОВЕНЬ';

  @override
  String get notSet => 'Не задан';

  @override
  String get keepGoing =>
      'Продолжайте учиться, чтобы перейти на следующий уровень!';

  @override
  String get yourStats => 'ВАША СТАТИСТИКА';

  @override
  String days(String count) {
    return 'Дней: $count';
  }

  @override
  String get studyToday => 'Время учёбы сегодня';

  @override
  String get continuePath => 'ПРОДОЛЖИТЬ ОБУЧЕНИЕ';

  @override
  String get nextLessonQ => 'Готовы к следующему уроку?';

  @override
  String get exploreUnits => 'Изучайте разделы и совершенствуйте английский.';

  @override
  String get startLearning => 'Начать обучение';

  @override
  String get notSignedIn => 'Вы не вошли.';

  @override
  String get pathTitle => 'ВАШ ПУТЬ';

  @override
  String get learnSubtitle => 'Продолжайте изучать английский.';

  @override
  String levelNow(String level) {
    return 'Ваш уровень: $level';
  }

  @override
  String loadError(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get noLevels => 'Уровни не найдены.';

  @override
  String get levelLocked => 'Уровень закрыт. Сначала пройдите предыдущий.';

  @override
  String get yourLevelBadge => 'ВАШ УРОВЕНЬ';
}
