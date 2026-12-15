// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get streak => 'Série';

  @override
  String get profile => 'Profil';

  @override
  String get progress => 'Progrès';

  @override
  String get learn => 'Apprendre';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get hearts => 'Cœurs';

  @override
  String get games => 'Jeux';

  @override
  String get chooseAvatar => 'Choisis ton avatar';

  @override
  String get home => 'Accueil';

  @override
  String get settings => 'PARAMÈTRES';

  @override
  String get currentLevel => 'Niveau actuel';

  @override
  String get changeAvatar => 'Changer d’avatar';

  @override
  String get nativeLanguage => 'Langue de l’interface';

  @override
  String get welcomeTitle3 => 'Apprends en t\'amusant.';

  @override
  String get welcomeBadge3 => 'JOUE ET PROGRESSE';

  @override
  String get welcomeSubtitle2 =>
      'Enrichis ton vocabulaire, maîtrise la grammaire et perfectionne ton accent avec des leçons immersives.';

  @override
  String get welcomeBadge1 => 'APPRENDRE AVEC FluIngua';

  @override
  String get welcomeTitle2 => 'Lis, écoute et maîtrise.';

  @override
  String get welcomeNext => 'Suivant';

  @override
  String get welcomeStart => 'Commencer';

  @override
  String get welcomeSubtitle3 =>
      'Des mini-jeux pour réviser, des séries à maintenir et de l\'XP à gagner.';

  @override
  String get welcomeBadge2 => 'APPRENDS À TON RYTHME';

  @override
  String get welcomeSubtitle1 =>
      'Des leçons courtes, des exercices ludiques et de vrais progrès conçus pour s\'intégrer à ton quotidien.';

  @override
  String get welcomeTitle1 => 'Apprends. Joue. Progresse.';

  @override
  String get loginBadge => 'BON RETOUR !';

  @override
  String get loginTitle => 'Ravi de te revoir';

  @override
  String get loginSubtitle => 'Continue là où tu t\'étais arrêté.';

  @override
  String get emailLabel => 'Adresse e-mail';

  @override
  String get emailHint => 'Votre adresse e-mail';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get passwordHint => '8 caractères minimum';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get loginButton => 'Se connecter';

  @override
  String get noAccount => 'Pas encore de compte ?';

  @override
  String get signupLink => 'S\'inscrire';

  @override
  String get errorLabel => 'Erreur';

  @override
  String get resetEmailPrompt => 'Saisis ton e-mail puis réessaie.';

  @override
  String get resetEmailSent => 'E-mail de réinitialisation envoyé.';

  @override
  String profileLoadError(String error) {
    return 'Erreur de chargement du profil : $error';
  }

  @override
  String get learner => 'Apprenant';

  @override
  String get level => 'Niveau';

  @override
  String get record => 'Record';

  @override
  String get wordsMastered => 'Mots maîtrisés';

  @override
  String get rewards => 'Récompenses';

  @override
  String get noBadges => 'Gagne de l’XP pour débloquer des badges !';

  @override
  String get darkMode => 'Mode sombre (bêta)';

  @override
  String get soundTitle => 'Son et prononciation';

  @override
  String get soundSubtitle => 'Lecture audio automatique des mots';

  @override
  String dailyReminder(String time) {
    return 'Rappel quotidien ($time)';
  }

  @override
  String get reminderTime => 'Heure du rappel';

  @override
  String get reminderError =>
      'Impossible de programmer le rappel. Vérifie que les notifications sont autorisées.';

  @override
  String get rescheduleError => 'Impossible de reprogrammer le rappel.';

  @override
  String get downloadedAudio => 'Audios téléchargés';

  @override
  String audioSize(String size) {
    return '$size Ko sur l’appareil';
  }

  @override
  String get clear => 'Vider';

  @override
  String get tracking => 'Mon suivi pédagogique';

  @override
  String get trackingSubtitle => 'Scores, temps d’apprentissage et progression';

  @override
  String get account => 'Compte';

  @override
  String get accountDetails => 'Détails du compte';

  @override
  String get changePassword => 'Changer le mot de passe';

  @override
  String get privacyData => 'Confidentialité et données';

  @override
  String get hello => 'BONJOUR 👋';

  @override
  String get dashSubtitle => 'Prêt à progresser en anglais aujourd’hui ?';

  @override
  String get yourLevel => 'TON NIVEAU ACTUEL';

  @override
  String get notSet => 'Non défini';

  @override
  String get keepGoing =>
      'Continue à apprendre pour atteindre le niveau suivant !';

  @override
  String get yourStats => 'TES STATISTIQUES';

  @override
  String days(String count) {
    return '$count jours';
  }

  @override
  String get studyToday => 'Temps étudié aujourd’hui';

  @override
  String get continuePath => 'CONTINUE TON PARCOURS';

  @override
  String get nextLessonQ => 'Prêt pour ta prochaine leçon ?';

  @override
  String get exploreUnits =>
      'Découvre tes unités et continue à améliorer ton anglais.';

  @override
  String get startLearning => 'Commencer à apprendre';

  @override
  String get notSignedIn => 'Utilisateur non connecté.';

  @override
  String get pathTitle => 'TON PARCOURS';

  @override
  String get learnSubtitle => 'Poursuivez votre parcours en anglais.';

  @override
  String levelNow(String level) {
    return 'Votre niveau actuel : $level';
  }

  @override
  String loadError(String error) {
    return 'Erreur : $error';
  }

  @override
  String get noLevels => 'Aucun niveau trouvé.';

  @override
  String get levelLocked =>
      'Ce niveau est verrouillé. Termine le niveau précédent.';

  @override
  String get yourLevelBadge => 'VOTRE NIVEAU';
}
