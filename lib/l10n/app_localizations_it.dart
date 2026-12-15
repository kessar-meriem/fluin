// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get streak => 'Serie';

  @override
  String get profile => 'Profilo';

  @override
  String get progress => 'Progressi';

  @override
  String get learn => 'Impara';

  @override
  String get logout => 'Esci';

  @override
  String get hearts => 'Cuori';

  @override
  String get games => 'Giochi';

  @override
  String get chooseAvatar => 'Scegli il tuo avatar';

  @override
  String get home => 'Home';

  @override
  String get settings => 'IMPOSTAZIONI';

  @override
  String get currentLevel => 'Livello attuale';

  @override
  String get changeAvatar => 'Cambia avatar';

  @override
  String get nativeLanguage => 'Lingua dell’app';

  @override
  String get welcomeTitle3 => 'Impara divertendoti.';

  @override
  String get welcomeBadge3 => 'GIOCA E MIGLIORA';

  @override
  String get welcomeSubtitle2 =>
      'Arricchisci il vocabolario, impara la grammatica e migliora la pronuncia.';

  @override
  String get welcomeBadge1 => 'IMPARA CON FluIngua';

  @override
  String get welcomeTitle2 => 'Leggi, ascolta e padroneggia.';

  @override
  String get welcomeNext => 'Avanti';

  @override
  String get welcomeStart => 'Inizia';

  @override
  String get welcomeSubtitle3 =>
      'Minigiochi per ripassare, serie da mantenere e XP da guadagnare.';

  @override
  String get welcomeBadge2 => 'IMPARA AL TUO RITMO';

  @override
  String get welcomeSubtitle1 =>
      'Lezioni brevi, esercizi divertenti e progressi concreti per la tua vita quotidiana.';

  @override
  String get welcomeTitle1 => 'Impara. Gioca. Migliora.';

  @override
  String get loginBadge => 'BENTORNATO!';

  @override
  String get loginTitle => 'È bello rivederti';

  @override
  String get loginSubtitle => 'Riprendi da dove avevi lasciato.';

  @override
  String get emailLabel => 'Indirizzo e-mail';

  @override
  String get emailHint => 'Il tuo indirizzo e-mail';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Almeno 8 caratteri';

  @override
  String get forgotPassword => 'Password dimenticata?';

  @override
  String get loginButton => 'Accedi';

  @override
  String get noAccount => 'Non hai ancora un account?';

  @override
  String get signupLink => 'Registrati';

  @override
  String get errorLabel => 'Errore';

  @override
  String get resetEmailPrompt => 'Inserisci la tua e-mail e riprova.';

  @override
  String get resetEmailSent => 'E-mail di reimpostazione inviata.';

  @override
  String profileLoadError(String error) {
    return 'Errore nel caricamento del profilo: $error';
  }

  @override
  String get learner => 'Studente';

  @override
  String get level => 'Livello';

  @override
  String get record => 'Record';

  @override
  String get wordsMastered => 'Parole imparate';

  @override
  String get rewards => 'Ricompense';

  @override
  String get noBadges => 'Guadagna XP per sbloccare i badge!';

  @override
  String get darkMode => 'Modalità scura (beta)';

  @override
  String get soundTitle => 'Audio e pronuncia';

  @override
  String get soundSubtitle => 'Riproduci le parole automaticamente';

  @override
  String dailyReminder(String time) {
    return 'Promemoria giornaliero ($time)';
  }

  @override
  String get reminderTime => 'Orario del promemoria';

  @override
  String get reminderError =>
      'Impossibile programmare il promemoria. Controlla che le notifiche siano consentite.';

  @override
  String get rescheduleError => 'Impossibile riprogrammare il promemoria.';

  @override
  String get downloadedAudio => 'Audio scaricati';

  @override
  String audioSize(String size) {
    return '$size KB sul dispositivo';
  }

  @override
  String get clear => 'Svuota';

  @override
  String get tracking => 'I miei progressi';

  @override
  String get trackingSubtitle => 'Punteggi, tempo di studio e progressi';

  @override
  String get account => 'Account';

  @override
  String get accountDetails => 'Dettagli dell’account';

  @override
  String get changePassword => 'Cambia password';

  @override
  String get privacyData => 'Privacy e dati';

  @override
  String get hello => 'CIAO 👋';

  @override
  String get dashSubtitle => 'Pronto a migliorare il tuo inglese oggi?';

  @override
  String get yourLevel => 'IL TUO LIVELLO ATTUALE';

  @override
  String get notSet => 'Non definito';

  @override
  String get keepGoing =>
      'Continua a studiare per raggiungere il prossimo livello!';

  @override
  String get yourStats => 'LE TUE STATISTICHE';

  @override
  String days(String count) {
    return '$count giorni';
  }

  @override
  String get studyToday => 'Tempo di studio oggi';

  @override
  String get continuePath => 'CONTINUA IL PERCORSO';

  @override
  String get nextLessonQ => 'Pronto per la prossima lezione?';

  @override
  String get exploreUnits =>
      'Scopri le unità e continua a migliorare il tuo inglese.';

  @override
  String get startLearning => 'Inizia a studiare';

  @override
  String get notSignedIn => 'Accesso non effettuato.';

  @override
  String get pathTitle => 'IL TUO PERCORSO';

  @override
  String get learnSubtitle => 'Continua il tuo percorso di inglese.';

  @override
  String levelNow(String level) {
    return 'Il tuo livello attuale: $level';
  }

  @override
  String loadError(String error) {
    return 'Errore: $error';
  }

  @override
  String get noLevels => 'Nessun livello trovato.';

  @override
  String get levelLocked => 'Livello bloccato. Completa prima il precedente.';

  @override
  String get yourLevelBadge => 'IL TUO LIVELLO';
}
