// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get streak => 'Racha';

  @override
  String get profile => 'Perfil';

  @override
  String get progress => 'Progreso';

  @override
  String get learn => 'Aprender';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get hearts => 'Vidas';

  @override
  String get games => 'Juegos';

  @override
  String get chooseAvatar => 'Elige tu avatar';

  @override
  String get home => 'Inicio';

  @override
  String get settings => 'AJUSTES';

  @override
  String get currentLevel => 'Nivel actual';

  @override
  String get changeAvatar => 'Cambiar avatar';

  @override
  String get nativeLanguage => 'Idioma de la aplicación';

  @override
  String get welcomeTitle3 => 'Aprende divirtiéndote.';

  @override
  String get welcomeBadge3 => 'JUEGA Y PROGRESA';

  @override
  String get welcomeSubtitle2 =>
      'Amplía tu vocabulario, domina la gramática y mejora tu pronunciación.';

  @override
  String get welcomeBadge1 => 'APRENDE CON FluIngua';

  @override
  String get welcomeTitle2 => 'Lee, escucha y domina.';

  @override
  String get welcomeNext => 'Siguiente';

  @override
  String get welcomeStart => 'Comenzar';

  @override
  String get welcomeSubtitle3 =>
      'Minijuegos para repasar, rachas que mantener y XP que ganar.';

  @override
  String get welcomeBadge2 => 'APRENDE A TU RITMO';

  @override
  String get welcomeSubtitle1 =>
      'Lecciones cortas, ejercicios divertidos y progreso real para tu día a día.';

  @override
  String get welcomeTitle1 => 'Aprende. Juega. Progresa.';

  @override
  String get loginBadge => '¡BIENVENIDO DE NUEVO!';

  @override
  String get loginTitle => 'Qué bueno verte de nuevo';

  @override
  String get loginSubtitle => 'Continúa donde lo dejaste.';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get emailHint => 'Tu correo electrónico';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get passwordHint => 'Mínimo 8 caracteres';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get loginButton => 'Iniciar sesión';

  @override
  String get noAccount => '¿Aún no tienes cuenta?';

  @override
  String get signupLink => 'Registrarse';

  @override
  String get errorLabel => 'Error';

  @override
  String get resetEmailPrompt =>
      'Introduce tu correo electrónico e inténtalo de nuevo.';

  @override
  String get resetEmailSent => 'Correo de restablecimiento enviado.';

  @override
  String profileLoadError(String error) {
    return 'Error al cargar el perfil: $error';
  }

  @override
  String get learner => 'Estudiante';

  @override
  String get level => 'Nivel';

  @override
  String get record => 'Récord';

  @override
  String get wordsMastered => 'Palabras dominadas';

  @override
  String get rewards => 'Recompensas';

  @override
  String get noBadges => '¡Gana XP para desbloquear insignias!';

  @override
  String get darkMode => 'Modo oscuro (beta)';

  @override
  String get soundTitle => 'Sonido y pronunciación';

  @override
  String get soundSubtitle => 'Reproducir las palabras automáticamente';

  @override
  String dailyReminder(String time) {
    return 'Recordatorio diario ($time)';
  }

  @override
  String get reminderTime => 'Hora del recordatorio';

  @override
  String get reminderError =>
      'No se pudo programar el recordatorio. Comprueba que las notificaciones estén permitidas.';

  @override
  String get rescheduleError => 'No se pudo reprogramar el recordatorio.';

  @override
  String get downloadedAudio => 'Audios descargados';

  @override
  String audioSize(String size) {
    return '$size KB en el dispositivo';
  }

  @override
  String get clear => 'Vaciar';

  @override
  String get tracking => 'Mi seguimiento de aprendizaje';

  @override
  String get trackingSubtitle => 'Puntuaciones, tiempo de estudio y progreso';

  @override
  String get account => 'Cuenta';

  @override
  String get accountDetails => 'Detalles de la cuenta';

  @override
  String get changePassword => 'Cambiar contraseña';

  @override
  String get privacyData => 'Privacidad y datos';

  @override
  String get hello => 'HOLA 👋';

  @override
  String get dashSubtitle => '¿Listo para mejorar tu inglés hoy?';

  @override
  String get yourLevel => 'TU NIVEL ACTUAL';

  @override
  String get notSet => 'Sin definir';

  @override
  String get keepGoing => '¡Sigue aprendiendo para llegar al siguiente nivel!';

  @override
  String get yourStats => 'TUS ESTADÍSTICAS';

  @override
  String days(String count) {
    return '$count días';
  }

  @override
  String get studyToday => 'Tiempo estudiado hoy';

  @override
  String get continuePath => 'CONTINÚA TU CAMINO';

  @override
  String get nextLessonQ => '¿Listo para tu próxima lección?';

  @override
  String get exploreUnits =>
      'Descubre tus unidades y sigue mejorando tu inglés.';

  @override
  String get startLearning => 'Empezar a aprender';

  @override
  String get notSignedIn => 'Sin sesión iniciada.';

  @override
  String get pathTitle => 'TU CAMINO';

  @override
  String get learnSubtitle => 'Continúa tu recorrido en inglés.';

  @override
  String levelNow(String level) {
    return 'Tu nivel actual: $level';
  }

  @override
  String loadError(String error) {
    return 'Error: $error';
  }

  @override
  String get noLevels => 'No se encontró ningún nivel.';

  @override
  String get levelLocked => 'Nivel bloqueado. Termina primero el anterior.';

  @override
  String get yourLevelBadge => 'TU NIVEL';
}
