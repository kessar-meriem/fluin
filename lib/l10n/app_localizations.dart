import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('ja'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('zh'),
  ];

  /// No description provided for @streak.
  ///
  /// In fr, this message translates to:
  /// **'Série'**
  String get streak;

  /// No description provided for @profile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get profile;

  /// No description provided for @progress.
  ///
  /// In fr, this message translates to:
  /// **'Progrès'**
  String get progress;

  /// No description provided for @learn.
  ///
  /// In fr, this message translates to:
  /// **'Apprendre'**
  String get learn;

  /// No description provided for @logout.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get logout;

  /// No description provided for @hearts.
  ///
  /// In fr, this message translates to:
  /// **'Cœurs'**
  String get hearts;

  /// No description provided for @games.
  ///
  /// In fr, this message translates to:
  /// **'Jeux'**
  String get games;

  /// No description provided for @chooseAvatar.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ton avatar'**
  String get chooseAvatar;

  /// No description provided for @home.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get home;

  /// No description provided for @settings.
  ///
  /// In fr, this message translates to:
  /// **'PARAMÈTRES'**
  String get settings;

  /// No description provided for @currentLevel.
  ///
  /// In fr, this message translates to:
  /// **'Niveau actuel'**
  String get currentLevel;

  /// No description provided for @changeAvatar.
  ///
  /// In fr, this message translates to:
  /// **'Changer d’avatar'**
  String get changeAvatar;

  /// No description provided for @nativeLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue de l’interface'**
  String get nativeLanguage;

  /// No description provided for @welcomeTitle3.
  ///
  /// In fr, this message translates to:
  /// **'Apprends en t\'amusant.'**
  String get welcomeTitle3;

  /// No description provided for @welcomeBadge3.
  ///
  /// In fr, this message translates to:
  /// **'JOUE ET PROGRESSE'**
  String get welcomeBadge3;

  /// No description provided for @welcomeSubtitle2.
  ///
  /// In fr, this message translates to:
  /// **'Enrichis ton vocabulaire, maîtrise la grammaire et perfectionne ton accent avec des leçons immersives.'**
  String get welcomeSubtitle2;

  /// No description provided for @welcomeBadge1.
  ///
  /// In fr, this message translates to:
  /// **'APPRENDRE AVEC FluIngua'**
  String get welcomeBadge1;

  /// No description provided for @welcomeTitle2.
  ///
  /// In fr, this message translates to:
  /// **'Lis, écoute et maîtrise.'**
  String get welcomeTitle2;

  /// No description provided for @welcomeNext.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get welcomeNext;

  /// No description provided for @welcomeStart.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get welcomeStart;

  /// No description provided for @welcomeSubtitle3.
  ///
  /// In fr, this message translates to:
  /// **'Des mini-jeux pour réviser, des séries à maintenir et de l\'XP à gagner.'**
  String get welcomeSubtitle3;

  /// No description provided for @welcomeBadge2.
  ///
  /// In fr, this message translates to:
  /// **'APPRENDS À TON RYTHME'**
  String get welcomeBadge2;

  /// No description provided for @welcomeSubtitle1.
  ///
  /// In fr, this message translates to:
  /// **'Des leçons courtes, des exercices ludiques et de vrais progrès conçus pour s\'intégrer à ton quotidien.'**
  String get welcomeSubtitle1;

  /// No description provided for @welcomeTitle1.
  ///
  /// In fr, this message translates to:
  /// **'Apprends. Joue. Progresse.'**
  String get welcomeTitle1;

  /// No description provided for @loginBadge.
  ///
  /// In fr, this message translates to:
  /// **'BON RETOUR !'**
  String get loginBadge;

  /// No description provided for @loginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ravi de te revoir'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Continue là où tu t\'étais arrêté.'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In fr, this message translates to:
  /// **'Votre adresse e-mail'**
  String get emailHint;

  /// No description provided for @passwordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In fr, this message translates to:
  /// **'8 caractères minimum'**
  String get passwordHint;

  /// No description provided for @forgotPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié ?'**
  String get forgotPassword;

  /// No description provided for @loginButton.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get loginButton;

  /// No description provided for @noAccount.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de compte ?'**
  String get noAccount;

  /// No description provided for @signupLink.
  ///
  /// In fr, this message translates to:
  /// **'S\'inscrire'**
  String get signupLink;

  /// No description provided for @errorLabel.
  ///
  /// In fr, this message translates to:
  /// **'Erreur'**
  String get errorLabel;

  /// No description provided for @resetEmailPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Saisis ton e-mail puis réessaie.'**
  String get resetEmailPrompt;

  /// No description provided for @resetEmailSent.
  ///
  /// In fr, this message translates to:
  /// **'E-mail de réinitialisation envoyé.'**
  String get resetEmailSent;

  /// No description provided for @profileLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de chargement du profil : {error}'**
  String profileLoadError(String error);

  /// No description provided for @learner.
  ///
  /// In fr, this message translates to:
  /// **'Apprenant'**
  String get learner;

  /// No description provided for @level.
  ///
  /// In fr, this message translates to:
  /// **'Niveau'**
  String get level;

  /// No description provided for @record.
  ///
  /// In fr, this message translates to:
  /// **'Record'**
  String get record;

  /// No description provided for @wordsMastered.
  ///
  /// In fr, this message translates to:
  /// **'Mots maîtrisés'**
  String get wordsMastered;

  /// No description provided for @rewards.
  ///
  /// In fr, this message translates to:
  /// **'Récompenses'**
  String get rewards;

  /// No description provided for @noBadges.
  ///
  /// In fr, this message translates to:
  /// **'Gagne de l’XP pour débloquer des badges !'**
  String get noBadges;

  /// No description provided for @darkMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode sombre (bêta)'**
  String get darkMode;

  /// No description provided for @soundTitle.
  ///
  /// In fr, this message translates to:
  /// **'Son et prononciation'**
  String get soundTitle;

  /// No description provided for @soundSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Lecture audio automatique des mots'**
  String get soundSubtitle;

  /// No description provided for @dailyReminder.
  ///
  /// In fr, this message translates to:
  /// **'Rappel quotidien ({time})'**
  String dailyReminder(String time);

  /// No description provided for @reminderTime.
  ///
  /// In fr, this message translates to:
  /// **'Heure du rappel'**
  String get reminderTime;

  /// No description provided for @reminderError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de programmer le rappel. Vérifie que les notifications sont autorisées.'**
  String get reminderError;

  /// No description provided for @rescheduleError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de reprogrammer le rappel.'**
  String get rescheduleError;

  /// No description provided for @downloadedAudio.
  ///
  /// In fr, this message translates to:
  /// **'Audios téléchargés'**
  String get downloadedAudio;

  /// No description provided for @audioSize.
  ///
  /// In fr, this message translates to:
  /// **'{size} Ko sur l’appareil'**
  String audioSize(String size);

  /// No description provided for @clear.
  ///
  /// In fr, this message translates to:
  /// **'Vider'**
  String get clear;

  /// No description provided for @tracking.
  ///
  /// In fr, this message translates to:
  /// **'Mon suivi pédagogique'**
  String get tracking;

  /// No description provided for @trackingSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Scores, temps d’apprentissage et progression'**
  String get trackingSubtitle;

  /// No description provided for @account.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get account;

  /// No description provided for @accountDetails.
  ///
  /// In fr, this message translates to:
  /// **'Détails du compte'**
  String get accountDetails;

  /// No description provided for @changePassword.
  ///
  /// In fr, this message translates to:
  /// **'Changer le mot de passe'**
  String get changePassword;

  /// No description provided for @privacyData.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité et données'**
  String get privacyData;

  /// No description provided for @hello.
  ///
  /// In fr, this message translates to:
  /// **'BONJOUR 👋'**
  String get hello;

  /// No description provided for @dashSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Prêt à progresser en anglais aujourd’hui ?'**
  String get dashSubtitle;

  /// No description provided for @yourLevel.
  ///
  /// In fr, this message translates to:
  /// **'TON NIVEAU ACTUEL'**
  String get yourLevel;

  /// No description provided for @notSet.
  ///
  /// In fr, this message translates to:
  /// **'Non défini'**
  String get notSet;

  /// No description provided for @keepGoing.
  ///
  /// In fr, this message translates to:
  /// **'Continue à apprendre pour atteindre le niveau suivant !'**
  String get keepGoing;

  /// No description provided for @yourStats.
  ///
  /// In fr, this message translates to:
  /// **'TES STATISTIQUES'**
  String get yourStats;

  /// No description provided for @days.
  ///
  /// In fr, this message translates to:
  /// **'{count} jours'**
  String days(String count);

  /// No description provided for @studyToday.
  ///
  /// In fr, this message translates to:
  /// **'Temps étudié aujourd’hui'**
  String get studyToday;

  /// No description provided for @continuePath.
  ///
  /// In fr, this message translates to:
  /// **'CONTINUE TON PARCOURS'**
  String get continuePath;

  /// No description provided for @nextLessonQ.
  ///
  /// In fr, this message translates to:
  /// **'Prêt pour ta prochaine leçon ?'**
  String get nextLessonQ;

  /// No description provided for @exploreUnits.
  ///
  /// In fr, this message translates to:
  /// **'Découvre tes unités et continue à améliorer ton anglais.'**
  String get exploreUnits;

  /// No description provided for @startLearning.
  ///
  /// In fr, this message translates to:
  /// **'Commencer à apprendre'**
  String get startLearning;

  /// No description provided for @notSignedIn.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateur non connecté.'**
  String get notSignedIn;

  /// No description provided for @pathTitle.
  ///
  /// In fr, this message translates to:
  /// **'TON PARCOURS'**
  String get pathTitle;

  /// No description provided for @learnSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Poursuivez votre parcours en anglais.'**
  String get learnSubtitle;

  /// No description provided for @levelNow.
  ///
  /// In fr, this message translates to:
  /// **'Votre niveau actuel : {level}'**
  String levelNow(String level);

  /// No description provided for @loadError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur : {error}'**
  String loadError(String error);

  /// No description provided for @noLevels.
  ///
  /// In fr, this message translates to:
  /// **'Aucun niveau trouvé.'**
  String get noLevels;

  /// No description provided for @levelLocked.
  ///
  /// In fr, this message translates to:
  /// **'Ce niveau est verrouillé. Termine le niveau précédent.'**
  String get levelLocked;

  /// No description provided for @yourLevelBadge.
  ///
  /// In fr, this message translates to:
  /// **'VOTRE NIVEAU'**
  String get yourLevelBadge;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'it',
    'ja',
    'pt',
    'ru',
    'tr',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
