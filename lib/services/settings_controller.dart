
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'firestore_service.dart';
import 'notification_service.dart';

/// User preferences: theme, sound, reminders and interface language.
class SettingsController extends ChangeNotifier {
  SettingsController._();

  static final instance = SettingsController._();

  ThemeMode _themeMode = ThemeMode.light;
  bool _soundEnabled = true;
  bool _remindersEnabled = false;
  int _reminderHour = 19;
  int _reminderMinute = 0;
  String _localeCode = 'fr';

  static const supportedLanguageCodes = [
    'ar', 'de', 'en', 'es', 'fr', 'it',
    'ja', 'pt', 'ru', 'tr', 'zh',
  ];

  ThemeMode get themeMode => _themeMode;
  bool get soundEnabled => _soundEnabled;
  bool get remindersEnabled => _remindersEnabled;
  int get reminderHour => _reminderHour;
  int get reminderMinute => _reminderMinute;
  String get localeCode => _localeCode;

  String get reminderLabel {
    final h = _reminderHour % 12 == 0 ? 12 : _reminderHour % 12;
    final m = _reminderMinute.toString().padLeft(2, '0');
    final period = _reminderHour < 12 ? 'AM' : 'PM';
    return '$h:$m $period';
  }

  /// Applies preferences loaded from the Firestore profile.
  void applyFromProfile(Map<String, dynamic> settings) {
    final mode =
        settings['themeMode'] == 'dark' ? ThemeMode.dark : ThemeMode.light;
    final sound = settings['soundEnabled'] != false;
    final reminders = settings['remindersEnabled'] == true;
    final hour = (settings['reminderHour'] as num?)?.toInt() ?? 19;
    final minute = (settings['reminderMinute'] as num?)?.toInt() ?? 0;

    final savedLocale = settings['locale'] as String?;
    final locale = supportedLanguageCodes.contains(savedLocale)
        ? savedLocale!
        : 'fr';

    final changed = mode != _themeMode ||
        sound != _soundEnabled ||
        reminders != _remindersEnabled ||
        hour != _reminderHour ||
        minute != _reminderMinute ||
        locale != _localeCode;

    _themeMode = mode;
    _soundEnabled = sound;
    _remindersEnabled = reminders;
    _reminderHour = hour;
    _reminderMinute = minute;
    _localeCode = locale;

    if (changed) scheduleMicrotask(notifyListeners);
  }

  /// Resets preferences when the user logs out.
  void reset() {
    applyFromProfile(const {});
  }

  Future<void> setLocale(String code) async {
    if (!supportedLanguageCodes.contains(code) || code == _localeCode) {
      return;
    }

    _localeCode = code;
    notifyListeners();
    await _save({'locale': code});
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    await _save({'themeMode': mode == ThemeMode.dark ? 'dark' : 'light'});
  }

  Future<void> setSoundEnabled(bool value) async {
    _soundEnabled = value;
    notifyListeners();
    await _save({'soundEnabled': value});
  }

  Future<bool> setRemindersEnabled(bool value) async {
    if (!kIsWeb) {
      try {
        if (value) {
          await NotificationService.instance.init();
          await NotificationService.instance.scheduleDailyReminder(
            hour: _reminderHour,
            minute: _reminderMinute,
          );
        } else {
          await NotificationService.instance.cancelReminders();
        }
      } catch (error) {
        debugPrint('RAPPEL QUOTIDIEN : $error');
        if (value) return false;
      }
    }

    _remindersEnabled = value;
    notifyListeners();
    await _save({'remindersEnabled': value});
    return true;
  }

  Future<bool> setReminderTime(int hour, int minute) async {
    _reminderHour = hour;
    _reminderMinute = minute;
    notifyListeners();

    var ok = true;

    if (_remindersEnabled && !kIsWeb) {
      try {
        await NotificationService.instance.init();
        await NotificationService.instance.scheduleDailyReminder(
          hour: hour,
          minute: minute,
        );
      } catch (error) {
        debugPrint('RAPPEL QUOTIDIEN : $error');
        ok = false;
      }
    }

    await _save({'reminderHour': hour, 'reminderMinute': minute});
    return ok;
  }

  Future<void> _save(Map<String, dynamic> values) async {
    try {
      await FirestoreService.instance.updateSettings(values);
    } catch (error) {
      debugPrint('RÉGLAGES : sauvegarde impossible ($error)');
    }
  }
}
