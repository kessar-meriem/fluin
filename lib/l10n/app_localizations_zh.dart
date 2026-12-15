// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get streak => '连续学习';

  @override
  String get profile => '个人资料';

  @override
  String get progress => '进度';

  @override
  String get learn => '学习';

  @override
  String get logout => '退出登录';

  @override
  String get hearts => '爱心';

  @override
  String get games => '游戏';

  @override
  String get chooseAvatar => '选择你的头像';

  @override
  String get home => '首页';

  @override
  String get settings => '设置';

  @override
  String get currentLevel => '当前等级';

  @override
  String get changeAvatar => '更换头像';

  @override
  String get nativeLanguage => '应用语言';

  @override
  String get welcomeTitle3 => '快乐学习。';

  @override
  String get welcomeBadge3 => '边玩边进步';

  @override
  String get welcomeSubtitle2 => '丰富词汇量，掌握语法，并通过沉浸式课程改善发音。';

  @override
  String get welcomeBadge1 => '与 FluIngua 一起学习';

  @override
  String get welcomeTitle2 => '阅读、聆听并掌握。';

  @override
  String get welcomeNext => '下一步';

  @override
  String get welcomeStart => '开始';

  @override
  String get welcomeSubtitle3 => '通过小游戏复习，保持学习连续记录，并赚取 XP。';

  @override
  String get welcomeBadge2 => '按照自己的节奏学习';

  @override
  String get welcomeSubtitle1 => '简短课程、有趣练习和切合日常生活的真实进步。';

  @override
  String get welcomeTitle1 => '学习。游戏。进步。';

  @override
  String get loginBadge => '欢迎回来！';

  @override
  String get loginTitle => '很高兴再次见到你';

  @override
  String get loginSubtitle => '从上次停止的地方继续。';

  @override
  String get emailLabel => '电子邮箱';

  @override
  String get emailHint => '输入你的电子邮箱';

  @override
  String get passwordLabel => '密码';

  @override
  String get passwordHint => '至少 8 个字符';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get loginButton => '登录';

  @override
  String get noAccount => '还没有账户？';

  @override
  String get signupLink => '注册';

  @override
  String get errorLabel => '错误';

  @override
  String get resetEmailPrompt => '请输入电子邮箱并重试。';

  @override
  String get resetEmailSent => '密码重置邮件已发送。';

  @override
  String profileLoadError(String error) {
    return '加载个人资料出错：$error';
  }

  @override
  String get learner => '学员';

  @override
  String get level => '等级';

  @override
  String get record => '最高纪录';

  @override
  String get wordsMastered => '已掌握单词';

  @override
  String get rewards => '奖励';

  @override
  String get noBadges => '赚取 XP 解锁徽章！';

  @override
  String get darkMode => '深色模式（测试版）';

  @override
  String get soundTitle => '声音和发音';

  @override
  String get soundSubtitle => '自动播放单词音频';

  @override
  String dailyReminder(String time) {
    return '每日提醒（$time）';
  }

  @override
  String get reminderTime => '提醒时间';

  @override
  String get reminderError => '无法设置提醒。请检查是否已允许通知。';

  @override
  String get rescheduleError => '无法重新设置提醒。';

  @override
  String get downloadedAudio => '已下载的音频';

  @override
  String audioSize(String size) {
    return '设备上占用 $size KB';
  }

  @override
  String get clear => '清除';

  @override
  String get tracking => '我的学习记录';

  @override
  String get trackingSubtitle => '分数、学习时间和进度';

  @override
  String get account => '账户';

  @override
  String get accountDetails => '账户详情';

  @override
  String get changePassword => '修改密码';

  @override
  String get privacyData => '隐私和数据';

  @override
  String get hello => '你好 👋';

  @override
  String get dashSubtitle => '今天准备好提升英语了吗？';

  @override
  String get yourLevel => '你当前的等级';

  @override
  String get notSet => '未设置';

  @override
  String get keepGoing => '继续学习，升到下一级！';

  @override
  String get yourStats => '你的统计';

  @override
  String days(String count) {
    return '$count 天';
  }

  @override
  String get studyToday => '今日学习时间';

  @override
  String get continuePath => '继续学习之路';

  @override
  String get nextLessonQ => '准备好下一课了吗？';

  @override
  String get exploreUnits => '探索单元，不断提高英语。';

  @override
  String get startLearning => '开始学习';

  @override
  String get notSignedIn => '未登录。';

  @override
  String get pathTitle => '你的学习路径';

  @override
  String get learnSubtitle => '继续你的英语学习。';

  @override
  String levelNow(String level) {
    return '当前等级：$level';
  }

  @override
  String loadError(String error) {
    return '错误：$error';
  }

  @override
  String get noLevels => '未找到等级。';

  @override
  String get levelLocked => '该等级已锁定，请先完成上一级。';

  @override
  String get yourLevelBadge => '你的等级';
}
