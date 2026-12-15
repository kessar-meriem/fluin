import 'package:material_ui/material_ui.dart';
import '../core/app_strings.dart';
import '../models/user_profile.dart';
import '../services/firestore_service.dart';
import '../theme/app_colors.dart';
import 'balloon_game_screen.dart';
import 'card_match_game_screen.dart';
import 'word_search_screen.dart';

const _levels = ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'];

int gameXp(String? level) =>
    const {'A1': 10, 'A2': 15, 'B1': 20, 'B2': 25, 'C1': 30, 'C2': 40}[level] ?? 10;

const _words = {
  'A1': 'cat dog car cup book bed sun son red pen hat hot',
  'A2': 'bridge ticket market doctor holiday weather kitchen chicken window winter quiet quite',
  'B1': 'achieve advice advise journey improve prove although through thought borrow lend effort',
  'B2': 'affect effect reliable relevant resilient assume resume ensure insure economic economy rise',
  'C1': 'meticulous tedious candid vivid elusive allusive scrutiny mutiny imply infer concise precise',
  'C2': 'ubiquitous ephemeral perfunctory peremptory ingenious ingenuous laconic sardonic obviate deviate equivocal unequivocal',
};

class GamesHubScreen extends StatefulWidget {
  final String? userLevel;
  const GamesHubScreen({super.key, this.userLevel});

  @override
  State<GamesHubScreen> createState() => _GamesHubScreenState();
}

class _GamesHubScreenState extends State<GamesHubScreen> {
  late final Stream<UserProfile?> _profile = FirestoreService.instance.profileStream();
  String? _selected;

  void _open(Widget screen) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));

  Widget _game(IconData icon, String title, String desc, String level, Widget screen) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.14), blurRadius: 18, offset: const Offset(0, 8))],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _open(screen),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Container(
                width: 64, height: 64,
                decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(18)),
                child: Icon(icon, color: AppColors.primary, size: 34),
              ),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                Text(desc, style: const TextStyle(color: AppColors.textSecondary)),
                const SizedBox(height: 6),
                Text('+${gameXp(level)} XP  +${gameXp(level) ~/ 2} 🪙', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
              ])),
              const CircleAvatar(backgroundColor: AppColors.primary, child: Icon(Icons.play_arrow_rounded, color: Colors.white)),
            ]),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return StreamBuilder<UserProfile?>(
      stream: _profile,
      builder: (context, snapshot) {
        final mine = snapshot.data?.level ?? widget.userLevel;
        final max = _levels.contains(mine) ? _levels.indexOf(mine!) : 0;
        final level = _selected ?? _levels[max];
        return Scaffold(
          backgroundColor: AppColors.warmBackground,
          appBar: AppBar(title: Text(s('gameHubTitle'))),
          body: ListView(padding: const EdgeInsets.all(18), children: [
            Text(s('gameHubSubtitle')),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFFF8A50), AppColors.primary]),
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 6))],
              ),
              child: Text('🏆 ${snapshot.data?.xp ?? 0} XP   🪙 ${snapshot.data?.coins ?? 0}', textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Colors.white)),
            ),
            const SizedBox(height: 12),
            Wrap(spacing: 8, children: [
              for (var i = 0; i < _levels.length; i++)
                ChoiceChip(
                  label: Text(i > max ? '🔒 ${_levels[i]}' : _levels[i]),
                  selected: level == _levels[i],
                  selectedColor: AppColors.peach,
                  onSelected: i > max ? null : (_) => setState(() => _selected = _levels[i]),
                ),
            ]),
            const SizedBox(height: 18),
            _game(Icons.grid_view_rounded, s('wordHunt'), s('wordHuntDesc'), level,
                WordSearchScreen(level: level, words: _words[level]!.split(' '), xp: gameXp(level))),
            _game(Icons.celebration_rounded, 'Balloon Pop 🎈', 'Memorize the word, pop its letters!', level,
                BalloonGameScreen(level: level, words: _words[level]!.split(' '), xp: gameXp(level))),
            _game(Icons.style, s('cardMatch'), s('cardMatchDesc'), level,
                Stack(children: [
                  CardMatchGameScreen(userLevel: level),
                  const SafeArea(child: Material(type: MaterialType.transparency, child: BackButton())),
                ])),
          ]),
        );
      },
    );
  }
}
