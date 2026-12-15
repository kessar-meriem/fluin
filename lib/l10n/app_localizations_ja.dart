// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get streak => '連続学習日数';

  @override
  String get profile => 'プロフィール';

  @override
  String get progress => '進捗';

  @override
  String get learn => '学習';

  @override
  String get logout => 'ログアウト';

  @override
  String get hearts => 'ライフ';

  @override
  String get games => 'ゲーム';

  @override
  String get chooseAvatar => 'アバターを選択';

  @override
  String get home => 'ホーム';

  @override
  String get settings => '設定';

  @override
  String get currentLevel => '現在のレベル';

  @override
  String get changeAvatar => 'アバターを変更';

  @override
  String get nativeLanguage => 'アプリの言語';

  @override
  String get welcomeTitle3 => '楽しみながら学ぼう。';

  @override
  String get welcomeBadge3 => '遊んで成長しよう';

  @override
  String get welcomeSubtitle2 => '語彙や文法を学び、実践的なレッスンで発音を磨きましょう。';

  @override
  String get welcomeBadge1 => 'FluInguaで学ぼう';

  @override
  String get welcomeTitle2 => '読んで、聞いて、身につけよう。';

  @override
  String get welcomeNext => '次へ';

  @override
  String get welcomeStart => '始める';

  @override
  String get welcomeSubtitle3 => '復習用のミニゲーム、連続学習記録、獲得できるXPが待っています。';

  @override
  String get welcomeBadge2 => '自分のペースで学ぼう';

  @override
  String get welcomeSubtitle1 => '毎日の生活に取り入れやすい、短いレッスンと楽しい練習で着実に上達できます。';

  @override
  String get welcomeTitle1 => '学ぼう。遊ぼう。成長しよう。';

  @override
  String get loginBadge => 'おかえりなさい！';

  @override
  String get loginTitle => 'また会えてうれしいです';

  @override
  String get loginSubtitle => '前回の続きから始めましょう。';

  @override
  String get emailLabel => 'メールアドレス';

  @override
  String get emailHint => 'メールアドレスを入力';

  @override
  String get passwordLabel => 'パスワード';

  @override
  String get passwordHint => '8文字以上';

  @override
  String get forgotPassword => 'パスワードをお忘れですか？';

  @override
  String get loginButton => 'ログイン';

  @override
  String get noAccount => 'アカウントをお持ちでないですか？';

  @override
  String get signupLink => '新規登録';

  @override
  String get errorLabel => 'エラー';

  @override
  String get resetEmailPrompt => 'メールアドレスを入力して、もう一度お試しください。';

  @override
  String get resetEmailSent => 'パスワード再設定メールを送信しました。';

  @override
  String profileLoadError(String error) {
    return 'プロフィールの読み込みエラー：$error';
  }

  @override
  String get learner => '学習者';

  @override
  String get level => 'レベル';

  @override
  String get record => '最高記録';

  @override
  String get wordsMastered => '習得した単語';

  @override
  String get rewards => 'ごほうび';

  @override
  String get noBadges => 'XPを集めてバッジを獲得しよう！';

  @override
  String get darkMode => 'ダークモード（ベータ）';

  @override
  String get soundTitle => '音声と発音';

  @override
  String get soundSubtitle => '単語の音声を自動再生';

  @override
  String dailyReminder(String time) {
    return '毎日のリマインダー（$time）';
  }

  @override
  String get reminderTime => 'リマインダーの時刻';

  @override
  String get reminderError => 'リマインダーを設定できません。通知が許可されているか確認してください。';

  @override
  String get rescheduleError => 'リマインダーを再設定できません。';

  @override
  String get downloadedAudio => 'ダウンロードした音声';

  @override
  String audioSize(String size) {
    return '端末内 $size KB';
  }

  @override
  String get clear => '削除';

  @override
  String get tracking => '学習の記録';

  @override
  String get trackingSubtitle => 'スコア、学習時間、進捗';

  @override
  String get account => 'アカウント';

  @override
  String get accountDetails => 'アカウント詳細';

  @override
  String get changePassword => 'パスワードを変更';

  @override
  String get privacyData => 'プライバシーとデータ';

  @override
  String get hello => 'こんにちは 👋';

  @override
  String get dashSubtitle => '今日も英語を上達させましょう！';

  @override
  String get yourLevel => '現在のレベル';

  @override
  String get notSet => '未設定';

  @override
  String get keepGoing => '次のレベルを目指して学習を続けよう！';

  @override
  String get yourStats => 'あなたの統計';

  @override
  String days(String count) {
    return '$count日';
  }

  @override
  String get studyToday => '今日の学習時間';

  @override
  String get continuePath => '学習を続ける';

  @override
  String get nextLessonQ => '次のレッスンの準備はいい？';

  @override
  String get exploreUnits => 'ユニットを見て英語力を伸ばそう。';

  @override
  String get startLearning => '学習を始める';

  @override
  String get notSignedIn => 'ログインしていません。';

  @override
  String get pathTitle => '学習コース';

  @override
  String get learnSubtitle => '英語の学習を続けましょう。';

  @override
  String levelNow(String level) {
    return '現在のレベル：$level';
  }

  @override
  String loadError(String error) {
    return 'エラー：$error';
  }

  @override
  String get noLevels => 'レベルが見つかりません。';

  @override
  String get levelLocked => 'このレベルはロック中です。前のレベルを完了してください。';

  @override
  String get yourLevelBadge => 'あなたのレベル';
}
