// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get streak => 'Streak';

  @override
  String get profile => 'Profile';

  @override
  String get progress => 'Progress';

  @override
  String get learn => 'Learn';

  @override
  String get logout => 'Log out';

  @override
  String get hearts => 'Hearts';

  @override
  String get games => 'Games';

  @override
  String get chooseAvatar => 'Choose your avatar';

  @override
  String get home => 'Home';

  @override
  String get settings => 'SETTINGS';

  @override
  String get currentLevel => 'Current level';

  @override
  String get changeAvatar => 'Change avatar';

  @override
  String get nativeLanguage => 'Interface language';

  @override
  String get welcomeTitle3 => 'Have fun while learning.';

  @override
  String get welcomeBadge3 => 'PLAY AND PROGRESS';

  @override
  String get welcomeSubtitle2 =>
      'Build your vocabulary, master grammar and improve your pronunciation with immersive lessons.';

  @override
  String get welcomeBadge1 => 'LEARN WITH FluIngua';

  @override
  String get welcomeTitle2 => 'Read, listen and master.';

  @override
  String get welcomeNext => 'Next';

  @override
  String get welcomeStart => 'Get started';

  @override
  String get welcomeSubtitle3 =>
      'Mini-games to review, streaks to maintain and XP to earn. Become bilingual without even noticing.';

  @override
  String get welcomeBadge2 => 'LEARN AT YOUR OWN PACE';

  @override
  String get welcomeSubtitle1 =>
      'Short lessons, fun exercises and real progress designed to fit your everyday life.';

  @override
  String get welcomeTitle1 => 'Learn. Play. Progress.';

  @override
  String get loginBadge => 'WELCOME BACK!';

  @override
  String get loginTitle => 'Nice to see you again';

  @override
  String get loginSubtitle => 'Continue where you left off.';

  @override
  String get emailLabel => 'Email address';

  @override
  String get emailHint => 'Your email address';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'At least 8 characters';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get loginButton => 'Log in';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get signupLink => 'Sign up';

  @override
  String get errorLabel => 'Error';

  @override
  String get resetEmailPrompt => 'Enter your email and try again.';

  @override
  String get resetEmailSent => 'Password reset email sent.';

  @override
  String profileLoadError(String error) {
    return 'Error loading profile: $error';
  }

  @override
  String get learner => 'Learner';

  @override
  String get level => 'Level';

  @override
  String get record => 'Best';

  @override
  String get wordsMastered => 'Words mastered';

  @override
  String get rewards => 'Rewards';

  @override
  String get noBadges => 'Earn XP to unlock badges!';

  @override
  String get darkMode => 'Dark mode (beta)';

  @override
  String get soundTitle => 'Sound and pronunciation';

  @override
  String get soundSubtitle => 'Play word audio automatically';

  @override
  String dailyReminder(String time) {
    return 'Daily reminder ($time)';
  }

  @override
  String get reminderTime => 'Reminder time';

  @override
  String get reminderError =>
      'Could not schedule the reminder. Check that notifications are allowed.';

  @override
  String get rescheduleError => 'Could not reschedule the reminder.';

  @override
  String get downloadedAudio => 'Downloaded audio';

  @override
  String audioSize(String size) {
    return '$size KB on this device';
  }

  @override
  String get clear => 'Clear';

  @override
  String get tracking => 'My learning progress';

  @override
  String get trackingSubtitle => 'Scores, study time and progress';

  @override
  String get account => 'Account';

  @override
  String get accountDetails => 'Account details';

  @override
  String get changePassword => 'Change password';

  @override
  String get privacyData => 'Privacy and data';

  @override
  String get hello => 'HELLO 👋';

  @override
  String get dashSubtitle => 'Ready to improve your English today?';

  @override
  String get yourLevel => 'YOUR CURRENT LEVEL';

  @override
  String get notSet => 'Not set';

  @override
  String get keepGoing => 'Keep learning to reach the next level!';

  @override
  String get yourStats => 'YOUR STATS';

  @override
  String days(String count) {
    return '$count days';
  }

  @override
  String get studyToday => 'Study time today';

  @override
  String get continuePath => 'CONTINUE YOUR PATH';

  @override
  String get nextLessonQ => 'Ready for your next lesson?';

  @override
  String get exploreUnits =>
      'Explore your units and keep improving your English.';

  @override
  String get startLearning => 'Start learning';

  @override
  String get notSignedIn => 'Not signed in.';

  @override
  String get pathTitle => 'YOUR PATH';

  @override
  String get learnSubtitle => 'Continue your English journey.';

  @override
  String levelNow(String level) {
    return 'Your current level: $level';
  }

  @override
  String loadError(String error) {
    return 'Error: $error';
  }

  @override
  String get noLevels => 'No level found.';

  @override
  String get levelLocked =>
      'This level is locked. Finish the previous level first.';

  @override
  String get yourLevelBadge => 'YOUR LEVEL';
}
