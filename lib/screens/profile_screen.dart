import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import '../core/avatars.dart';
import '../core/constants.dart';
import '../l10n/app_localizations.dart';
import '../models/user_profile.dart';
import '../services/firestore_service.dart';
import '../services/settings_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import '../theme/app_text_styles.dart';
import 'account_details_screen.dart';
import 'progress_history_screen.dart';
import 'local_study_sessions_screen.dart';
import 'change_password_screen.dart';
import 'privacy_data_screen.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  final UserProfile profile;
  const ProfileScreen({super.key, required this.profile});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final SettingsController _settings = SettingsController.instance;

  // Flux Firestore : le profil se met à jour en direct (série, mots, avatar…).
  late final Stream<UserProfile?> _profileStream =
  FirestoreService.instance.profileStream();

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _toggleReminders(bool value) async {
    final ok = await _settings.setRemindersEnabled(value);
    if (!ok && mounted) {
      _showMessage(AppLocalizations.of(context)!.reminderError);
    }
  }

  Future<void> _pickReminderTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _settings.reminderHour, minute: _settings.reminderMinute),
      // Sélecteur d'heure en AM / PM.
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
        child: child!,
      ),
    );
    if (picked == null) return;

    final ok = await _settings.setReminderTime(picked.hour, picked.minute);
    if (!ok && mounted) _showMessage(AppLocalizations.of(context)!.rescheduleError);
  }

  void _open(Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  static const _menuTranslations = <String, Map<String, String>>{
    'fr': {'menu': 'Menu', 'sessions': "Sessions d'étude", 'progress': 'Suivi pédagogique', 'privacy': 'Confidentialité et données'},
    'en': {'menu': 'Menu', 'sessions': 'Study sessions', 'progress': 'Learning progress', 'privacy': 'Privacy and data'},
    'ar': {'menu': 'القائمة', 'sessions': 'جلسات الدراسة', 'progress': 'التقدم التعليمي', 'privacy': 'الخصوصية والبيانات'},
    'de': {'menu': 'Menü', 'sessions': 'Lernsitzungen', 'progress': 'Lernfortschritt', 'privacy': 'Datenschutz und Daten'},
    'es': {'menu': 'Menú', 'sessions': 'Sesiones de estudio', 'progress': 'Progreso de aprendizaje', 'privacy': 'Privacidad y datos'},
    'it': {'menu': 'Menu', 'sessions': 'Sessioni di studio', 'progress': 'Progresso di apprendimento', 'privacy': 'Privacy e dati'},
    'pt': {'menu': 'Menu', 'sessions': 'Sessões de estudo', 'progress': 'Progresso de aprendizagem', 'privacy': 'Privacidade e dados'},
    'ru': {'menu': 'Меню', 'sessions': 'Учебные занятия', 'progress': 'Учебный прогресс', 'privacy': 'Конфиденциальность и данные'},
    'tr': {'menu': 'Menü', 'sessions': 'Çalışma oturumları', 'progress': 'Öğrenme ilerlemesi', 'privacy': 'Gizlilik ve veriler'},
    'ja': {'menu': 'メニュー', 'sessions': '学習セッション', 'progress': '学習の進捗', 'privacy': 'プライバシーとデータ'},
    'zh': {'menu': '菜单', 'sessions': '学习记录', 'progress': '学习进度', 'privacy': '隐私与数据'},
  };

  String _menuText(String key) =>
      _menuTranslations[_settings.localeCode]?[key] ?? _menuTranslations['en']![key]!;

  static const _languages = {
    'en': 'English', 'fr': 'Français', 'de': 'Deutsch', 'es': 'Español',
    'it': 'Italiano', 'pt': 'Português', 'ru': 'Русский', 'tr': 'Türkçe',
    'zh': '中文', 'ja': '日本語', 'ar': 'العربية',
  };

  @override
  Widget build(BuildContext context) {
    final c = AppPalette.of(context);
    final l10n = AppLocalizations.of(context)!;

    return StreamBuilder<UserProfile?>(
      stream: _profileStream,
      initialData: widget.profile,
      builder: (context, snapshot) {
        final p = snapshot.data ?? widget.profile;
        final best = p.bestStreak > p.streak ? p.bestStreak : p.streak;

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.profile),
            actions: [
              PopupMenuButton<String>(
                tooltip: _menuText('menu'),
                onSelected: (value) {
                  switch (value) {
                    case 'sessions':
                      _open(const LocalStudySessionsScreen());
                      break;
                    case 'progress':
                      _open(const ProgressHistoryScreen());
                      break;
                    case 'privacy':
                      _open(const PrivacyDataScreen());
                      break;
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(value: 'sessions', child: ListTile(
                    dense: true, leading: Icon(Icons.storage_outlined),
                    title: Text(_menuText('sessions')))),
                  PopupMenuItem(value: 'progress', child: ListTile(
                    dense: true, leading: Icon(Icons.insights_outlined),
                    title: Text(_menuText('progress')))),
                  PopupMenuItem(value: 'privacy', child: ListTile(
                    dense: true, leading: Icon(Icons.shield_outlined),
                    title: Text(_menuText('privacy')))),
                ],
              ),
            ],
          ),
          body: ListenableBuilder(
            listenable: _settings,
            builder: (context, _) => ListView(padding: const EdgeInsets.all(AppDimensions.padding), children: [
              Center(
                child: GestureDetector(
                  onTap: () => _open(AccountDetailsScreen(profile: p)),
                  child: CircleAvatar(
                    radius: 48,
                    backgroundColor: AppColors.primaryLight,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: KeepColors(child: Image.asset(avatarAsset(p.avatar), fit: BoxFit.contain)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.spaceM),
              Center(
                child: Text(
                  p.displayName.isEmpty ? l10n.learner : p.displayName,
                  style: AppTextStyles.h2.copyWith(color: c.textPrimary),
                ),
              ),
              Center(child: Text(p.email, style: AppTextStyles.bodySecondary.copyWith(color: c.textSecondary))),
              const SizedBox(height: AppDimensions.spaceL),
              Row(children: [
                _Stat(l10n.level, p.level ?? '—'),
                _Stat('XP', '${p.xp}'),
                _Stat(l10n.streak, '${p.streak} 🔥'),
              ]),
              // NOUVEAU : record de série et mots maîtrisés
              const SizedBox(height: AppDimensions.spaceS),
              Row(children: [
                _Stat(l10n.record, '$best 🔥'),
                _Stat(l10n.wordsMastered, '${p.wordsMastered}'),
              ]),
              const SizedBox(height: AppDimensions.spaceL),
              Text(l10n.rewards, style: AppTextStyles.label.copyWith(color: c.textPrimary)),
              const SizedBox(height: AppDimensions.spaceS),
              p.badges.isEmpty
                  ? Text(l10n.noBadges,
                  style: AppTextStyles.bodySecondary.copyWith(color: c.textSecondary))
                  : Wrap(spacing: 8, children: [
                for (final b in p.badges)
                  Chip(avatar: const Icon(Icons.workspace_premium, size: 18), label: Text(b)),
              ]),
              const Divider(height: 40),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.language),
                title: Text(l10n.nativeLanguage),
                trailing: DropdownButton<String>(
                  value: _settings.localeCode,
                  items: [
                    for (final e in _languages.entries)
                      DropdownMenuItem(value: e.key, child: Text(e.value)),
                  ],
                  onChanged: (code) {
                    if (code != null) _settings.setLocale(code);
                  },
                ),
              ),
              // NOUVEAU : mode d'affichage
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                activeThumbColor: AppColors.primary,
                title: Text(l10n.darkMode),
                value: _settings.themeMode == ThemeMode.dark,
                onChanged: (v) => _settings.setThemeMode(v ? ThemeMode.dark : ThemeMode.light),
              ),
              // NOUVEAU : son et prononciation
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                activeThumbColor: AppColors.primary,
                title: Text(l10n.soundTitle),
                subtitle: Text(l10n.soundSubtitle),
                value: _settings.soundEnabled,
                onChanged: _settings.setSoundEnabled,
              ),
              // Rappel quotidien (existant) : l'heure est maintenant réglable et enregistrée.
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                activeThumbColor: AppColors.primary,
                title: Text(l10n.dailyReminder(_settings.reminderLabel)),
                value: _settings.remindersEnabled,
                onChanged: _toggleReminders,
              ),
              if (_settings.remindersEnabled)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.reminderTime),
                  trailing: Text(_settings.reminderLabel,
                      style: AppTextStyles.label.copyWith(color: AppColors.primary)),
                  onTap: _pickReminderTime,
                ),
              const Divider(height: 40),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.insights_outlined),
                title: Text(l10n.tracking),
                subtitle: Text(l10n.trackingSubtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _open(const ProgressHistoryScreen()),
              ),
              const Divider(height: 40),
              // NOUVEAU : compte
              Text(l10n.account, style: AppTextStyles.label.copyWith(color: c.textPrimary)),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.badge_outlined),
                title: Text(l10n.accountDetails),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _open(AccountDetailsScreen(profile: p)),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.lock_outline_rounded),
                title: Text(l10n.changePassword),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _open(const ChangePasswordScreen()),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.shield_outlined),
                title: Text(l10n.privacyData),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _open(const PrivacyDataScreen()),
              ),
              const SizedBox(height: AppDimensions.spaceL),
              OutlinedButton.icon(
                icon: const Icon(Icons.logout),
                label: Text(l10n.logout),
                onPressed: () async {
                  Navigator.popUntil(context, (r) => r.isFirst); // revient à AuthGate
                  _settings.reset();
                  await FirebaseAuth.instance.signOut();
                },
              ),
              const SizedBox(height: AppDimensions.spaceM),
              Center(
                child: Text('FluIngUA v$kAppVersion',
                    style: AppTextStyles.bodySecondary.copyWith(fontSize: 12, color: c.textSecondary)),
              ),
            ]),
          ),
        );
      },
    );
  }
}

class _Stat extends StatelessWidget {
  final String label, value;
  const _Stat(this.label, this.value);
  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(AppDimensions.spaceM),
      decoration: BoxDecoration(
          color: AppPalette.of(context).primaryLight,
          borderRadius: BorderRadius.circular(AppDimensions.borderRadius)),
      child: Column(children: [
        Text(value, style: AppTextStyles.h2.copyWith(color: AppColors.primary)),
        Text(label, textAlign: TextAlign.center,
            style: AppTextStyles.bodySecondary.copyWith(color: AppPalette.of(context).textSecondary)),
      ]),
    ),
  );
}
