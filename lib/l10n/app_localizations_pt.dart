// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get streak => 'Sequência';

  @override
  String get profile => 'Perfil';

  @override
  String get progress => 'Progresso';

  @override
  String get learn => 'Aprender';

  @override
  String get logout => 'Terminar sessão';

  @override
  String get hearts => 'Corações';

  @override
  String get games => 'Jogos';

  @override
  String get chooseAvatar => 'Escolhe o teu avatar';

  @override
  String get home => 'Início';

  @override
  String get settings => 'CONFIGURAÇÕES';

  @override
  String get currentLevel => 'Nível atual';

  @override
  String get changeAvatar => 'Alterar avatar';

  @override
  String get nativeLanguage => 'Idioma da aplicação';

  @override
  String get welcomeTitle3 => 'Aprende a divertir-te.';

  @override
  String get welcomeBadge3 => 'JOGA E EVOLUI';

  @override
  String get welcomeSubtitle2 =>
      'Enriquece o teu vocabulário, aprende gramática e aperfeiçoa a pronúncia.';

  @override
  String get welcomeBadge1 => 'APRENDE COM FluIngua';

  @override
  String get welcomeTitle2 => 'Lê, ouve e domina.';

  @override
  String get welcomeNext => 'Seguinte';

  @override
  String get welcomeStart => 'Começar';

  @override
  String get welcomeSubtitle3 =>
      'Minijogos para rever, sequências para manter e XP para ganhar.';

  @override
  String get welcomeBadge2 => 'APRENDE AO TEU RITMO';

  @override
  String get welcomeSubtitle1 =>
      'Lições curtas, exercícios divertidos e progresso real para o teu dia a dia.';

  @override
  String get welcomeTitle1 => 'Aprende. Joga. Evolui.';

  @override
  String get loginBadge => 'BEM-VINDO DE VOLTA!';

  @override
  String get loginTitle => 'Que bom ver-te novamente';

  @override
  String get loginSubtitle => 'Continua de onde paraste.';

  @override
  String get emailLabel => 'Endereço de e-mail';

  @override
  String get emailHint => 'O teu endereço de e-mail';

  @override
  String get passwordLabel => 'Palavra-passe';

  @override
  String get passwordHint => 'Pelo menos 8 caracteres';

  @override
  String get forgotPassword => 'Esqueceste a palavra-passe?';

  @override
  String get loginButton => 'Entrar';

  @override
  String get noAccount => 'Ainda não tens uma conta?';

  @override
  String get signupLink => 'Registar';

  @override
  String get errorLabel => 'Erro';

  @override
  String get resetEmailPrompt => 'Introduz o teu e-mail e tenta novamente.';

  @override
  String get resetEmailSent => 'E-mail de redefinição enviado.';

  @override
  String profileLoadError(String error) {
    return 'Erro ao carregar o perfil: $error';
  }

  @override
  String get learner => 'Aprendiz';

  @override
  String get level => 'Nível';

  @override
  String get record => 'Recorde';

  @override
  String get wordsMastered => 'Palavras dominadas';

  @override
  String get rewards => 'Recompensas';

  @override
  String get noBadges => 'Ganhe XP para desbloquear medalhas!';

  @override
  String get darkMode => 'Modo escuro (beta)';

  @override
  String get soundTitle => 'Som e pronúncia';

  @override
  String get soundSubtitle => 'Reproduzir as palavras automaticamente';

  @override
  String dailyReminder(String time) {
    return 'Lembrete diário ($time)';
  }

  @override
  String get reminderTime => 'Hora do lembrete';

  @override
  String get reminderError =>
      'Não foi possível agendar o lembrete. Verifique se as notificações estão permitidas.';

  @override
  String get rescheduleError => 'Não foi possível reagendar o lembrete.';

  @override
  String get downloadedAudio => 'Áudios baixados';

  @override
  String audioSize(String size) {
    return '$size KB no dispositivo';
  }

  @override
  String get clear => 'Limpar';

  @override
  String get tracking => 'Meu acompanhamento';

  @override
  String get trackingSubtitle => 'Pontuações, tempo de estudo e progresso';

  @override
  String get account => 'Conta';

  @override
  String get accountDetails => 'Detalhes da conta';

  @override
  String get changePassword => 'Alterar senha';

  @override
  String get privacyData => 'Privacidade e dados';

  @override
  String get hello => 'OLÁ 👋';

  @override
  String get dashSubtitle => 'Pronto para melhorar seu inglês hoje?';

  @override
  String get yourLevel => 'SEU NÍVEL ATUAL';

  @override
  String get notSet => 'Não definido';

  @override
  String get keepGoing => 'Continue aprendendo para chegar ao próximo nível!';

  @override
  String get yourStats => 'SUAS ESTATÍSTICAS';

  @override
  String days(String count) {
    return '$count dias';
  }

  @override
  String get studyToday => 'Tempo estudado hoje';

  @override
  String get continuePath => 'CONTINUE SUA TRILHA';

  @override
  String get nextLessonQ => 'Pronto para a próxima lição?';

  @override
  String get exploreUnits =>
      'Explore as unidades e continue melhorando seu inglês.';

  @override
  String get startLearning => 'Começar a aprender';

  @override
  String get notSignedIn => 'Não conectado.';

  @override
  String get pathTitle => 'SUA TRILHA';

  @override
  String get learnSubtitle => 'Continue sua jornada no inglês.';

  @override
  String levelNow(String level) {
    return 'Seu nível atual: $level';
  }

  @override
  String loadError(String error) {
    return 'Erro: $error';
  }

  @override
  String get noLevels => 'Nenhum nível encontrado.';

  @override
  String get levelLocked => 'Nível bloqueado. Termine o anterior primeiro.';

  @override
  String get yourLevelBadge => 'SEU NÍVEL';
}
