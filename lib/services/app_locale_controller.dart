import 'dart:async';

import 'package:flutter/material.dart';

import 'firestore_service.dart';

class AppLocaleController extends ChangeNotifier {
  AppLocaleController._();
  static final instance = AppLocaleController._();

  static const supportedCodes = <String>[
    'en', 'fr', 'de', 'es', 'it', 'pt', 'ru', 'tr', 'zh', 'ja', 'ar',
  ];

  String _code = 'en';
  String get code => _code;
  Locale get locale => Locale(_code);

  void applyFromProfile(Map<String, dynamic> settings) {
    final next = settings['locale']?.toString();
    if (next == null || !supportedCodes.contains(next) || next == _code) return;
    _code = next;
    scheduleMicrotask(notifyListeners);
  }

  Future<void> setCode(String code) async {
    if (!supportedCodes.contains(code) || code == _code) return;
    _code = code;
    notifyListeners();
    await FirestoreService.instance.updateSettings({'locale': code});
  }
}

class AppLanguage {
  final String code;
  final String label;
  final String nativeLabel;
  const AppLanguage(this.code, this.label, this.nativeLabel);

  static const all = <AppLanguage>[
    AppLanguage('en', 'English', 'English'),
    AppLanguage('fr', 'French', 'Français'),
    AppLanguage('de', 'German', 'Deutsch'),
    AppLanguage('es', 'Spanish', 'Español'),
    AppLanguage('it', 'Italian', 'Italiano'),
    AppLanguage('pt', 'Portuguese', 'Português'),
    AppLanguage('ru', 'Russian', 'Русский'),
    AppLanguage('tr', 'Turkish', 'Türkçe'),
    AppLanguage('zh', 'Chinese', '中文'),
    AppLanguage('ja', 'Japanese', '日本語'),
    AppLanguage('ar', 'Arabic', 'العربية'),
  ];
}
