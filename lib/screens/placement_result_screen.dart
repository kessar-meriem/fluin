import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../core/constants.dart';
import '../models/placement_result.dart';
import '../services/api_service.dart';
import '../services/firestore_service.dart';
import '../services/settings_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_button.dart';

const Map<String, String> _levelNames = {
  'A1': 'Les bases',
  'A2': 'Élémentaire',
  'B1': 'Intermédiaire',
  'B2': 'Intermédiaire avancé',
  'C1': 'Avancé',
  'C2': 'Maîtrise',
};

List<Map<String, dynamic>> _maps(dynamic value) => value is List
    ? value.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList()
    : <Map<String, dynamic>>[];

String _s(Map<String, dynamic>? map, String key) =>
    (map?[key] ?? '').toString().trim();

/// Résultat du test de niveau + rapport complet rédigé par l'IA à partir des
/// vraies réponses (erreurs expliquées, points forts/faibles, plan d'étude).
/// « Voir mon parcours » enregistre le niveau et le rapport dans Firebase.
class PlacementResultView extends StatefulWidget {
  final String level;
  final List<PlacementAnswer> answers;
  final VoidCallback onRetake;

  const PlacementResultView({
    super.key,
    required this.level,
    required this.answers,
    required this.onRetake,
  });

  @override
  State<PlacementResultView> createState() => _PlacementResultViewState();
}

class _PlacementResultViewState extends State<PlacementResultView> {
  bool _isSaving = false;
  bool _loadingReport = true;
  String? _reportError;
  Map<String, dynamic>? _report;
  bool _showAll = false;

  int get _correct => widget.answers.where((a) => a.isCorrect).length;
  int get _total => widget.answers.length;
  int get _percentage => _total == 0 ? 0 : (_correct * 100 / _total).round();
  int get _xp => _correct * kXpPerCorrect;

  List<Map<String, dynamic>> get _answersPayload =>
      widget.answers.map((a) => a.toApi()).toList();

  @override
  void initState() {
    super.initState();
    _loadReport();
  }

  Future<void> _loadReport() async {
    setState(() {
      _loadingReport = true;
      _reportError = null;
    });
    try {
      final report = await ApiService.instance.placementReport(
        answers: _answersPayload,
        language: SettingsController.instance.localeCode,
      );
      if (!mounted) return;
      setState(() {
        _report = report;
        _loadingReport = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _reportError = '$error';
        _loadingReport = false;
      });
    }
  }

  Future<void> _saveAndContinue() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    try {
      final saved = await ApiService.instance.recordPlacement(
        answers: _answersPayload,
        report: _report,
      );
      if (saved['level']?.toString().toUpperCase() != widget.level.toUpperCase()) {
        throw Exception('Le niveau calculé par le serveur ne correspond pas au résultat affiché.');
      }

      // Le backend utilise Firebase Admin pour enregistrer level et
      // placementCompleted=true. Les règles Firestore interdisent volontairement
      // au client de modifier ces deux champs : ne pas appeler saveLevel() ici.
      final profile = await FirestoreService.instance
          .watchUserProfile(FirebaseAuth.instance.currentUser!.uid)
          .first;
      final profileData = profile.data();
      if (!profile.exists || profileData?['placementCompleted'] != true) {
        throw Exception(
          'Le serveur a enregistré le résultat, mais placementCompleted '
          'est encore false dans Firestore. Vérifie la configuration Firebase '
          'du backend et de l’application.',
        );
      }
      await FirestoreService.instance.touchStreak();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ton parcours a été enregistré avec succès !')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Impossible d’enregistrer ton niveau : $error'),
          duration: const Duration(seconds: 6),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  // ── UI ──────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final c = AppPalette.of(context);
    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppDimensions.padding),
                children: [
                  _header(c),
                  const SizedBox(height: AppDimensions.spaceL),
                  ..._reportSections(c),
                  const SizedBox(height: AppDimensions.spaceM),
                  _answersSection(c),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimensions.padding,
                AppDimensions.spaceS,
                AppDimensions.padding,
                AppDimensions.spaceM,
              ),
              child: Column(
                children: [
                  AppButton(
                    text: _isSaving ? 'Enregistrement...' : 'Voir mon parcours',
                    trailingIcon: _isSaving ? null : Icons.arrow_forward,
                    isLoading: _isSaving,
                    onPressed: _isSaving ? null : _saveAndContinue,
                  ),
                  TextButton(
                    onPressed: _isSaving ? null : widget.onRetake,
                    child: const Text('Refaire le test'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(AppPalette c, String title, IconData icon, List<Widget> children,
      {Color? accent}) {
    final color = accent ?? AppColors.primary;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: AppDimensions.spaceM),
      padding: const EdgeInsets.all(AppDimensions.spaceM),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
        border: Border.all(color: c.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: 8),
            Expanded(
              child: Text(title,
                  style: AppTextStyles.h2.copyWith(fontSize: 17, color: c.textPrimary)),
            ),
          ]),
          const SizedBox(height: AppDimensions.spaceS),
          ...children,
        ],
      ),
    );
  }

  Widget _text(AppPalette c, String text, {bool bold = false, Color? color, bool italic = false}) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: AppTextStyles.body.copyWith(
          color: color ?? c.textPrimary,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          fontStyle: italic ? FontStyle.italic : FontStyle.normal,
        ),
      ),
    );
  }

  Widget _header(AppPalette c) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.padding),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
        border: Border.all(color: c.border),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: c.primaryLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('TEST TERMINÉ !', style: AppTextStyles.badge),
          ),
          const SizedBox(height: AppDimensions.spaceM),
          Container(
            width: 96,
            height: 96,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            padding: const EdgeInsets.all(10),
            child: Image.asset(
              'assets/images/fox_logo_without_background.png',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.emoji_events, color: Colors.white, size: 44),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceM),
          Text(
            'Niveau ${widget.level} : ${_levelNames[widget.level] ?? ''}',
            textAlign: TextAlign.center,
            style: AppTextStyles.h2.copyWith(fontSize: 24, color: c.textPrimary),
          ),
          const SizedBox(height: AppDimensions.spaceM),
          Row(children: [
            Expanded(child: _statBox(c, 'SCORE', '$_percentage%', '($_correct/$_total)')),
            const SizedBox(width: AppDimensions.spaceS),
            Expanded(child: _statBox(c, 'XP GAGNÉS', '+$_xp', 'XP')),
            const SizedBox(width: AppDimensions.spaceS),
            Expanded(child: _statBox(c, 'PIÈCES', '+${_correct * 2}', '🪙')),
          ]),
        ],
      ),
    );
  }

  Widget _statBox(AppPalette c, String label, String value, String detail) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
      decoration: BoxDecoration(
        color: c.inputFill,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(children: [
        Text(label, style: AppTextStyles.badge.copyWith(fontSize: 10)),
        const SizedBox(height: 4),
        Text(value,
            style: AppTextStyles.h2.copyWith(fontSize: 20, color: AppColors.primary)),
        Text(detail, style: AppTextStyles.bodySecondary.copyWith(fontSize: 11, color: c.textSecondary)),
      ]),
    );
  }

  List<Widget> _reportSections(AppPalette c) {
    if (_loadingReport) {
      return [
        _card(c, 'Analyse de tes réponses', Icons.auto_awesome, [
          const Center(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          ),
          _text(c, 'L’IA analyse tes erreurs et prépare ton rapport complet… (jusqu’à 30 secondes)',
              italic: true),
        ]),
      ];
    }
    final report = _report;
    if (report == null) {
      return [
        _card(c, 'Analyse indisponible', Icons.cloud_off, [
          _text(c, 'Le rapport n’a pas pu être généré : ${_reportError ?? ''}'),
          TextButton.icon(
            onPressed: _loadReport,
            icon: const Icon(Icons.refresh),
            label: const Text('Réessayer'),
          ),
        ], accent: AppColors.error),
      ];
    }

    final breakdown = _maps(report['level_breakdown']);
    final strengths = _maps(report['strengths']);
    final weaknesses = _maps(report['weaknesses']);
    final mistakes = _maps(report['mistakes']);
    final plan = _maps(report['study_plan']);
    final goals = report['next_goals'] is List
        ? (report['next_goals'] as List).map((e) => e.toString()).toList()
        : <String>[];
    final isAi = report['source'] == 'ai';

    return [
      _card(c, isAi ? 'Ton rapport personnalisé (IA)' : 'Ton rapport', Icons.insights, [
        _text(c, _s(report, 'summary')),
        _text(c, _s(report, 'level_justification'), italic: true),
      ]),
      if (breakdown.isNotEmpty)
        _card(c, 'Résultats par niveau', Icons.bar_chart, [
          for (final row in breakdown) _levelBar(c, row),
        ]),
      if (strengths.isNotEmpty)
        _card(c, 'Tes points forts', Icons.thumb_up_alt_outlined, [
          for (final item in strengths)
            _bullet(c, _s(item, 'topic'), _s(item, 'comment'), AppColors.success),
        ], accent: AppColors.success),
      if (weaknesses.isNotEmpty)
        _card(c, 'À travailler en priorité', Icons.flag_outlined, [
          for (final item in weaknesses)
            _bullet(
              c,
              '${_s(item, 'topic')}${_s(item, 'priority') == 'high' ? '  ⚠️' : ''}',
              _s(item, 'comment'),
              AppColors.error,
            ),
        ], accent: AppColors.error),
      if (mistakes.isNotEmpty)
        _card(c, 'Tes erreurs expliquées (${mistakes.length})', Icons.school_outlined, [
          for (final mistake in mistakes) _mistake(c, mistake),
        ]),
      if (plan.isNotEmpty)
        _card(c, 'Ton plan d’étude', Icons.checklist, [
          for (var i = 0; i < plan.length; i++)
            _bullet(c, '${i + 1}. ${_s(plan[i], 'title')}', _s(plan[i], 'description'),
                AppColors.primary),
        ]),
      if (goals.isNotEmpty)
        _card(c, 'Prochains objectifs', Icons.track_changes, [
          for (final goal in goals) _text(c, '• $goal'),
        ]),
      if (_s(report, 'encouragement').isNotEmpty)
        _card(c, 'Un mot pour toi', Icons.favorite_border, [
          _text(c, _s(report, 'encouragement'), italic: true),
        ]),
    ];
  }

  Widget _levelBar(AppPalette c, Map<String, dynamic> row) {
    final pct = (row['percentage'] as num?)?.toInt() ?? 0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(children: [
        SizedBox(
          width: 32,
          child: Text('${row['level']}',
              style: AppTextStyles.label.copyWith(color: c.textPrimary)),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: pct / 100,
              minHeight: 10,
              color: pct >= 60 ? AppColors.success : AppColors.error,
              backgroundColor: c.inputFill,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text('${row['correct']}/${row['total']}',
            style: AppTextStyles.bodySecondary.copyWith(color: c.textSecondary)),
      ]),
    );
  }

  Widget _bullet(AppPalette c, String title, String body, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (title.isNotEmpty)
          Text(title,
              style: AppTextStyles.label.copyWith(color: color, fontSize: 14)),
        if (body.isNotEmpty)
          Text(body, style: AppTextStyles.body.copyWith(color: c.textPrimary)),
      ]),
    );
  }

  Widget _mistake(AppPalette c, Map<String, dynamic> mistake) {
    PlacementAnswer? answer;
    for (final a in widget.answers) {
      if (a.question.id == _s(mistake, 'question_id')) answer = a;
    }
    final example = _s(mistake, 'example');
    final tip = _s(mistake, 'tip');
    final rule = _s(mistake, 'rule');
    final correctForm = _s(mistake, 'correct_form');
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(AppDimensions.spaceM),
      decoration: BoxDecoration(
        color: c.inputFill,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.error.withValues(alpha: 0.35)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (answer != null) ...[
          _text(c, answer.question.prompt, bold: true),
          Text.rich(TextSpan(
            style: AppTextStyles.body.copyWith(color: c.textSecondary),
            children: [
              const TextSpan(text: 'Ta réponse : '),
              TextSpan(
                text: answer.selectedText,
                style: const TextStyle(
                    decoration: TextDecoration.lineThrough, color: AppColors.error),
              ),
            ],
          )),
          const SizedBox(height: 4),
        ],
        if (correctForm.isNotEmpty)
          _text(c, 'Correction : « $correctForm »', bold: true, color: AppColors.success),
        if (rule.isNotEmpty) _text(c, 'Règle : $rule', bold: true),
        _text(c, _s(mistake, 'why_wrong')),
        if (example.isNotEmpty) _text(c, 'Exemple : $example', italic: true),
        if (tip.isNotEmpty) _text(c, '💡 $tip'),
      ]),
    );
  }

  Widget _answersSection(AppPalette c) {
    final answers = widget.answers;
    final indexes = [
      for (var i = 0; i < answers.length; i++)
        if (_showAll || !answers[i].isCorrect) i,
    ];
    return _card(c, _showAll ? 'Toutes tes réponses' : 'Tes réponses fausses',
        Icons.fact_check_outlined, [
      if (indexes.isEmpty) _text(c, 'Aucune erreur, bravo !'),
      for (final i in indexes)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(
              answers[i].isCorrect ? Icons.check_circle : Icons.cancel,
              size: 18,
              color: answers[i].isCorrect ? AppColors.success : AppColors.error,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '${i + 1}. ${answers[i].question.prompt}  →  ${answers[i].selectedText}'
                '${answers[i].isCorrect ? '' : '  (✔ ${answers[i].question.correctAnswer})'}',
                style: AppTextStyles.bodySecondary.copyWith(color: c.textPrimary),
              ),
            ),
          ]),
        ),
      TextButton(
        onPressed: () => setState(() => _showAll = !_showAll),
        child: Text(_showAll ? 'Voir seulement les erreurs' : 'Voir toutes les réponses'),
      ),
    ]);
  }
}
