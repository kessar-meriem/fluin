import 'package:flutter/widgets.dart';
import '../services/app_locale_controller.dart';

class AppStrings {
  final String code;
  const AppStrings(this.code);

  static AppStrings of(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    return AppStrings(AppLocaleController.supportedCodes.contains(code) ? code : 'en');
  }

  static const _copy = <String, Map<String, String>>{
    'en': {
      'homeGreeting': 'Good morning', 'homeSubtitle': 'Ready to make progress today?',
      'level': 'Current level', 'nextLevel': 'Keep learning to reach the next level.',
      'stats': 'Your progress', 'xp': 'XP', 'coins': 'Coins', 'streak': 'Streak',
      'minutesToday': 'Study time today', 'continue': 'Continue your path',
      'nextLesson': 'Ready for your next lesson?', 'explore': 'Explore units and keep improving your English.',
      'startLearning': 'Start learning', 'learn': 'Learn', 'games': 'Games', 'profile': 'Profile',
      'gameHubTitle': 'Play & practice', 'gameHubSubtitle': 'Short games that turn practice into rewards.',
      'wordHunt': 'Word Hunt Map', 'wordHuntDesc': 'Find the target word hidden in the map.',
      'wordOrder': 'Word Builder', 'wordOrderDesc': 'Put the words in the right order.',
      'cardMatch': 'Card Match', 'cardMatchDesc': 'Match words with their pictures.', 'play': 'Play',
      'reward': 'Reward', 'coinsEarned': 'coins earned', 'back': 'Back', 'check': 'Check', 'next': 'Next',
      'correct': 'Great job!', 'tryAgain': 'Not quite. Try again.', 'language': 'App language',
      'settings': 'Settings', 'chooseLanguage': 'Choose the language for the whole app',
      'locked': 'Locked', 'found': 'Found', 'target': 'Find this word', 'mapTip': 'Tap the word on the map',
      'organizeTip': 'Tap the words in the correct order', 'completed': 'Challenge complete!',
    },
    'fr': {
      'homeGreeting': 'Bonjour', 'homeSubtitle': 'Prêt à progresser aujourd’hui ?', 'level': 'Niveau actuel', 'nextLevel': 'Continue à apprendre pour atteindre le niveau suivant.', 'stats': 'Ta progression', 'xp': 'XP', 'coins': 'Pièces', 'streak': 'Série', 'minutesToday': 'Temps étudié aujourd’hui', 'continue': 'Continue ton parcours', 'nextLesson': 'Prêt pour ta prochaine leçon ?', 'explore': 'Découvre tes unités et continue à améliorer ton anglais.', 'startLearning': 'Commencer à apprendre', 'learn': 'Apprendre', 'games': 'Jeux', 'profile': 'Profil', 'gameHubTitle': 'Jouer et progresser', 'gameHubSubtitle': 'Des jeux courts pour apprendre en gagnant des récompenses.', 'wordHunt': 'Carte de mots', 'wordHuntDesc': 'Trouve le mot cible caché sur la carte.', 'wordOrder': 'Mots mélangés', 'wordOrderDesc': 'Remets les mots dans le bon ordre.', 'cardMatch': 'Jeu de cartes', 'cardMatchDesc': 'Associe les mots à leurs images.', 'play': 'Jouer', 'reward': 'Récompense', 'coinsEarned': 'pièces gagnées', 'back': 'Retour', 'check': 'Vérifier', 'next': 'Suivant', 'correct': 'Bravo !', 'tryAgain': 'Pas tout à fait. Réessaie.', 'language': 'Langue de l’application', 'settings': 'Réglages', 'chooseLanguage': 'Choisis la langue de toute l’application', 'locked': 'Verrouillé', 'found': 'Trouvé', 'target': 'Trouve ce mot', 'mapTip': 'Touche le mot sur la carte', 'organizeTip': 'Touche les mots dans le bon ordre', 'completed': 'Défi terminé !',
    },
    'de': {'homeGreeting':'Guten Morgen','homeSubtitle':'Bereit, heute Fortschritte zu machen?','level':'Aktuelles Niveau','stats':'Dein Fortschritt','xp':'XP','coins':'Münzen','streak':'Serie','minutesToday':'Lernzeit heute','continue':'Lernpfad fortsetzen','startLearning':'Lernen starten','learn':'Lernen','games':'Spiele','profile':'Profil','gameHubTitle':'Spielen & lernen','gameHubSubtitle':'Kurze Spiele mit Belohnungen.','wordHunt':'Wortkarte','wordHuntDesc':'Finde das Zielwort auf der Karte.','wordOrder':'Wort-Baukasten','wordOrderDesc':'Bringe die Wörter in die richtige Reihenfolge.','cardMatch':'Kartenpaare','cardMatchDesc':'Ordne Wörter den Bildern zu.','play':'Spielen','reward':'Belohnung','coinsEarned':'Münzen verdient','back':'Zurück','check':'Prüfen','next':'Weiter','correct':'Sehr gut!','tryAgain':'Noch nicht. Versuch es erneut.','language':'App-Sprache','settings':'Einstellungen','chooseLanguage':'Wähle die Sprache für die gesamte App','locked':'Gesperrt','found':'Gefunden','target':'Finde dieses Wort','mapTip':'Tippe das Wort auf der Karte an','organizeTip':'Tippe die Wörter in der richtigen Reihenfolge an','completed':'Herausforderung geschafft!'},
    'es': {'homeGreeting':'Buenos días','homeSubtitle':'¿Listo para progresar hoy?','level':'Nivel actual','stats':'Tu progreso','xp':'XP','coins':'Monedas','streak':'Racha','minutesToday':'Tiempo estudiado hoy','continue':'Continúa tu camino','startLearning':'Empezar a aprender','learn':'Aprender','games':'Juegos','profile':'Perfil','gameHubTitle':'Juega y practica','gameHubSubtitle':'Juegos breves con recompensas.','wordHunt':'Mapa de palabras','wordHuntDesc':'Encuentra la palabra objetivo en el mapa.','wordOrder':'Ordena palabras','wordOrderDesc':'Pon las palabras en el orden correcto.','cardMatch':'Parejas','cardMatchDesc':'Une palabras con imágenes.','play':'Jugar','reward':'Recompensa','coinsEarned':'monedas ganadas','back':'Atrás','check':'Comprobar','next':'Siguiente','correct':'¡Muy bien!','tryAgain':'Casi. Inténtalo otra vez.','language':'Idioma de la app','settings':'Ajustes','chooseLanguage':'Elige el idioma de toda la app','locked':'Bloqueado','found':'Encontrado','target':'Encuentra esta palabra','mapTip':'Toca la palabra en el mapa','organizeTip':'Toca las palabras en el orden correcto','completed':'¡Reto completado!'},
  };

  String get(String key) => _copy[code]?[key] ?? _copy['en']![key] ?? key;
  String call(String key) => get(key);
}

extension AppStringsX on BuildContext { AppStrings get strings => AppStrings.of(this); }
