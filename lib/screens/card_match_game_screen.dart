import '../services/api_service.dart';
import 'games_hub_screen.dart' show gameXp;
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

class WordImagePair {
  final String word;
  final String imageAsset;

  const WordImagePair({required this.word, required this.imageAsset});
}

class _GameCard {
  final String id;
  final String pairKey;
  final String displayText;
  final String? imageAsset;
  final bool isImageCard;
  bool isRevealed;
  bool isMatched;

  _GameCard({
    required this.id,
    required this.pairKey,
    required this.displayText,
    this.imageAsset,
    required this.isImageCard,
    this.isRevealed = false,
    this.isMatched = false,
  });
}

class CardMatchGameScreen extends StatefulWidget {
  final String? userLevel;
  final String backgroundAsset;

  const CardMatchGameScreen({
    super.key,
    this.userLevel,
    this.backgroundAsset = 'assets/games/card_game_bg.png',
  });

  @override
  State<CardMatchGameScreen> createState() => _CardMatchGameScreenState();
}

class _CardMatchGameScreenState extends State<CardMatchGameScreen> {
  DateTime _gameStartedAt = DateTime.now();
  static const List<String> levels = ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'];

  static const Map<String, List<WordImagePair>> levelDecks = {
    'A1': [
      WordImagePair(word: 'boy', imageAsset: 'assets/games/cards/boy.png'),
      WordImagePair(word: 'apple', imageAsset: 'assets/games/cards/apple.png'),
      WordImagePair(word: 'cat', imageAsset: 'assets/games/cards/cat.png'),
      WordImagePair(word: 'water', imageAsset: 'assets/games/cards/water.png'),
      WordImagePair(word: 'book', imageAsset: 'assets/games/cards/book.png'),
      WordImagePair(word: 'house', imageAsset: 'assets/games/cards/house.png'),
    ],
    'A2': [
      WordImagePair(word: 'train', imageAsset: 'assets/games/cards/train.png'),
      WordImagePair(
        word: 'doctor',
        imageAsset: 'assets/games/cards/doctor.png',
      ),
      WordImagePair(
        word: 'weather',
        imageAsset: 'assets/games/cards/weather.png',
      ),
      WordImagePair(
        word: 'kitchen',
        imageAsset: 'assets/games/cards/kitchen.png',
      ),
      WordImagePair(
        word: 'ticket',
        imageAsset: 'assets/games/cards/ticket.png',
      ),
      WordImagePair(
        word: 'neighbor',
        imageAsset: 'assets/games/cards/neighbor.png',
      ),
    ],
    'B1': [
      WordImagePair(
        word: 'waterfall',
        imageAsset: 'assets/games/cards/waterfall.png',
      ),
      WordImagePair(
        word: 'campsite',
        imageAsset: 'assets/games/cards/campsite.png',
      ),
      WordImagePair(
        word: 'suitcase',
        imageAsset: 'assets/games/cards/suitcase.png',
      ),
      WordImagePair(
        word: 'traffic',
        imageAsset: 'assets/games/cards/traffic.png',
      ),
      WordImagePair(
        word: 'harvest',
        imageAsset: 'assets/games/cards/harvest.png',
      ),
      WordImagePair(
        word: 'wildlife',
        imageAsset: 'assets/games/cards/wildlife.png',
      ),
    ],
    'B2': [
      WordImagePair(
        word: 'laboratory',
        imageAsset: 'assets/games/cards/laboratory.png',
      ),
      WordImagePair(
        word: 'courtroom',
        imageAsset: 'assets/games/cards/courtroom.png',
      ),
      WordImagePair(
        word: 'sculpture',
        imageAsset: 'assets/games/cards/sculpture.png',
      ),
      WordImagePair(
        word: 'wildfire',
        imageAsset: 'assets/games/cards/wildfire.png',
      ),
      WordImagePair(
        word: 'construction',
        imageAsset: 'assets/games/cards/construction.png',
      ),
      WordImagePair(
        word: 'negotiation',
        imageAsset: 'assets/games/cards/negotiation.png',
      ),
    ],
    'C1': [
      WordImagePair(
        word: 'deforestation',
        imageAsset: 'assets/games/cards/deforestation.png',
      ),
      WordImagePair(
        word: 'excavation',
        imageAsset: 'assets/games/cards/excavation.png',
      ),
      WordImagePair(
        word: 'surveillance',
        imageAsset: 'assets/games/cards/surveillance.png',
      ),
      WordImagePair(
        word: 'biodiversity',
        imageAsset: 'assets/games/cards/biodiversity.png',
      ),
      WordImagePair(
        word: 'drought',
        imageAsset: 'assets/games/cards/drought.png',
      ),
      WordImagePair(
        word: 'skyscraper',
        imageAsset: 'assets/games/cards/skyscraper.png',
      ),
    ],
    'C2': [
      WordImagePair(
        word: 'labyrinth',
        imageAsset: 'assets/games/cards/labyrinth.png',
      ),
      WordImagePair(
        word: 'fortress',
        imageAsset: 'assets/games/cards/fortress.png',
      ),
      WordImagePair(
        word: 'glacier',
        imageAsset: 'assets/games/cards/glacier.png',
      ),
      WordImagePair(
        word: 'catacomb',
        imageAsset: 'assets/games/cards/catacomb.png',
      ),
      WordImagePair(
        word: 'archipelago',
        imageAsset: 'assets/games/cards/archipelago.png',
      ),
      WordImagePair(
        word: 'metamorphosis',
        imageAsset: 'assets/games/cards/metamorphosis.png',
      ),
    ],
  };

  late String _allowedLevel;
  late String _selectedLevel;
  List<_GameCard> _cards = [];
  int? _firstSelectedIndex;
  bool _isChecking = false;
  int _moves = 0;
  int _score = 0;
  int _combo = 0;
  int _bestCombo = 0;
  int _elapsedSeconds = 0;
  Timer? _timer;
  Timer? _flipBackTimer;
  Set<int> _errorIndices = {};

  String _normalizeLevel(String? raw) {
    final cleaned = (raw ?? '').trim().toUpperCase();
    return levels.contains(cleaned) ? cleaned : 'A1';
  }

  bool _isLevelUnlocked(String level) {
    final userIndex = levels.indexOf(_allowedLevel);
    final levelIndex = levels.indexOf(level);
    return levelIndex != -1 && levelIndex <= userIndex;
  }

  String? get _nextUnlockedLevel {
    final currentIndex = levels.indexOf(_selectedLevel);
    if (currentIndex == -1 || currentIndex + 1 >= levels.length) return null;
    final candidate = levels[currentIndex + 1];
    return _isLevelUnlocked(candidate) ? candidate : null;
  }

  String _formatTime(int seconds) {
    final mins = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  int get _totalPairs => _cards.length ~/ 2;

  int get _matchedPairs => _cards.where((c) => c.isMatched).length ~/ 2;

  void _startTimerIfNeeded() {
    if (_timer != null && _timer!.isActive) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _elapsedSeconds += 1;
      });
    });
  }

  void _resetSessionState() {
    _timer?.cancel();
    _timer = null;
    _flipBackTimer?.cancel();
    _flipBackTimer = null;
    _firstSelectedIndex = null;
    _isChecking = false;
    _moves = 0;
    _score = 0;
    _combo = 0;
    _bestCombo = 0;
    _elapsedSeconds = 0;
    _errorIndices = {};
  }

  @override
  void initState() {
    super.initState();
    _allowedLevel = _normalizeLevel(widget.userLevel);
    _selectedLevel = _allowedLevel;
    _loadLevel(_selectedLevel);
  }

  @override
  void didUpdateWidget(covariant CardMatchGameScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final updatedAllowed = _normalizeLevel(widget.userLevel);
    if (updatedAllowed != _allowedLevel) {
      _allowedLevel = updatedAllowed;
      _selectedLevel = _allowedLevel;
      _loadLevel(_selectedLevel);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _flipBackTimer?.cancel();
    super.dispose();
  }

  void _loadLevel(String level) {
    _resetSessionState();
    final targetLevel = _isLevelUnlocked(level) ? level : _allowedLevel;
    final pairs = levelDecks[targetLevel] ?? levelDecks['A1']!;
    final List<_GameCard> deck = [];

    for (var i = 0; i < pairs.length; i++) {
      final pair = pairs[i];
      deck.add(
        _GameCard(
          id: '${targetLevel}_word_$i',
          pairKey: pair.word,
          displayText: pair.word,
          isImageCard: false,
        ),
      );
      deck.add(
        _GameCard(
          id: '${targetLevel}_img_$i',
          pairKey: pair.word,
          displayText: pair.word,
          imageAsset: pair.imageAsset,
          isImageCard: true,
        ),
      );
    }

    deck.shuffle();
    setState(() {
      _selectedLevel = targetLevel;
      _cards = deck;
    });
  }

  void _onCardTap(int index) {
    if (_isChecking) return;
    final card = _cards[index];
    if (card.isRevealed || card.isMatched) return;

    _startTimerIfNeeded();

    setState(() {
      card.isRevealed = true;
    });

    if (_firstSelectedIndex == null) {
      _firstSelectedIndex = index;
      return;
    }

    final firstIdx = _firstSelectedIndex!;
    _firstSelectedIndex = null;

    final firstCard = _cards[firstIdx];
    final secondCard = _cards[index];

    final isMatch =
        firstCard.pairKey == secondCard.pairKey &&
        firstCard.isImageCard != secondCard.isImageCard;

    if (isMatch) {
      setState(() {
        _moves += 1;
        firstCard.isMatched = true;
        secondCard.isMatched = true;
        _combo += 1;
        if (_combo > _bestCombo) {
          _bestCombo = _combo;
        }
        _score += 100 * _combo;
      });
      _checkVictory();
    } else {
      setState(() {
        _moves += 1;
        _combo = 0;
        _isChecking = true;
        _errorIndices = {firstIdx, index};
      });
      _flipBackTimer = Timer(const Duration(milliseconds: 800), () {
        if (!mounted) return;
        setState(() {
          firstCard.isRevealed = false;
          secondCard.isRevealed = false;
          _errorIndices = {};
          _isChecking = false;
        });
      });
    }
  }

  int _calculateStars() {
    if (_moves <= 8) return 3;
    if (_moves <= 12) return 2;
    return 1;
  }

  void _checkVictory() {
    if (_cards.every((c) => c.isMatched)) {
      ApiService.instance
          .recordGameReward(game: 'card_match', level: (widget.userLevel ?? 'A1'), duration: DateTime.now().difference(_gameStartedAt))
          .catchError((Object error) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Récompense non enregistrée : $error')),
          );
        }
        return <String, dynamic>{};
      });
      _gameStartedAt = DateTime.now();
      _timer?.cancel();
      final stars = _calculateStars();
      final nextLevel = _nextUnlockedLevel;

      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
          ),
          title: Text(
            'Niveau $_selectedLevel réussi !',
            style: AppTextStyles.h2,
            textAlign: TextAlign.center,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  final earned = i < stars;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Icon(
                      earned ? Icons.star : Icons.star_border,
                      color: earned ? AppColors.primary : AppColors.textHint,
                      size: 36,
                    ),
                  );
                }),
              ),
              const SizedBox(height: AppDimensions.spaceM),
              Text('Score : $_score pts', style: AppTextStyles.label),
              const SizedBox(height: AppDimensions.spaceS / 2),
              Text(
                'Temps : ${_formatTime(_elapsedSeconds)}  •  Coups : $_moves',
                style: AppTextStyles.bodySecondary,
              ),
              if (_bestCombo >= 2) ...[
                const SizedBox(height: AppDimensions.spaceS / 2),
                Text(
                  'Meilleur combo : x$_bestCombo',
                  style: AppTextStyles.badge,
                ),
              ],
            ],
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            if (nextLevel != null) ...[
              TextButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  _loadLevel(_selectedLevel);
                },
                child: Text(
                  'Rejouer',
                  style: AppTextStyles.label.copyWith(color: AppColors.primary),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pop(ctx);
                  _loadLevel(nextLevel);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.spaceM,
                    vertical: AppDimensions.spaceS,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.buttonBorderRadius,
                    ),
                  ),
                  child: Text('Niveau $nextLevel', style: AppTextStyles.button),
                ),
              ),
            ] else
              GestureDetector(
                onTap: () {
                  Navigator.pop(ctx);
                  _loadLevel(_selectedLevel);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.spaceL,
                    vertical: AppDimensions.spaceS,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.buttonBorderRadius,
                    ),
                  ),
                  child: const Text('Rejouer', style: AppTextStyles.button),
                ),
              ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final progressValue = _totalPairs == 0 ? 0.0 : _matchedPairs / _totalPairs;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              widget.backgroundAsset,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const ColoredBox(color: AppColors.background),
            ),
            ColoredBox(color: AppColors.background.withValues(alpha: 0.78)),
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.spaceM,
                    vertical: AppDimensions.spaceS,
                  ),
                  color: AppColors.background.withValues(alpha: 0.9),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Jeu de cartes', style: AppTextStyles.h2),
                      GestureDetector(
                        onTap: () => _loadLevel(_selectedLevel),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Icon(
                            Icons.refresh,
                            color: AppColors.textPrimary,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceS),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingSmall,
                  ),
                  child: Row(
                    children: levels.map((lvl) {
                      final isAllowed = _isLevelUnlocked(lvl);
                      final isSelected = lvl == _selectedLevel;
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.spaceS / 2,
                        ),
                        child: GestureDetector(
                          onTap: isAllowed ? () => _loadLevel(lvl) : null,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : (isAllowed
                                        ? AppColors.surface
                                        : AppColors.lockedBg),
                              borderRadius: BorderRadius.circular(
                                AppDimensions.borderRadius,
                              ),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.border,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  lvl,
                                  style: AppTextStyles.label.copyWith(
                                    color: isAllowed
                                        ? (isSelected
                                              ? Colors.white
                                              : AppColors.textPrimary)
                                        : AppColors.lockedText,
                                  ),
                                ),
                                if (!isAllowed) ...[
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.lock,
                                    size: 14,
                                    color: AppColors.lockedText,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceS),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.spaceM,
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.spaceM,
                      vertical: AppDimensions.spaceS,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.borderRadius,
                      ),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.timer_outlined,
                                  size: 18,
                                  color: AppColors.primary,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _formatTime(_elapsedSeconds),
                                  style: AppTextStyles.label,
                                ),
                              ],
                            ),
                            Text(
                              'Score : $_score',
                              style: AppTextStyles.label.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            if (_combo >= 2)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryLight,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Combo x$_combo',
                                  style: AppTextStyles.badge,
                                ),
                              )
                            else
                              Text(
                                'Coups : $_moves',
                                style: AppTextStyles.bodySecondary,
                              ),
                          ],
                        ),
                        const SizedBox(height: AppDimensions.spaceS),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: progressValue,
                                  minHeight: 8,
                                  backgroundColor: AppColors.barBg,
                                  color: AppColors.success,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppDimensions.spaceS),
                            Text(
                              '$_matchedPairs/$_totalPairs',
                              style: AppTextStyles.badge,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceS),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: AppDimensions.spaceS,
                          mainAxisSpacing: AppDimensions.spaceS,
                          childAspectRatio: 0.85,
                        ),
                    itemCount: _cards.length,
                    itemBuilder: (context, index) =>
                        _buildCardTile(_cards[index], index),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardTile(_GameCard card, int index) {
    final visible = card.isRevealed || card.isMatched;
    final isError = _errorIndices.contains(index);

    final Color bgColor = card.isMatched
        ? AppColors.successLight
        : isError
        ? AppColors.primaryLight
        : (visible ? AppColors.surface : AppColors.primaryLight);

    final Color borderColor = card.isMatched
        ? AppColors.success
        : isError
        ? AppColors.error
        : (visible ? AppColors.primary : AppColors.border);

    return GestureDetector(
      onTap: () => _onCardTap(index),
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: visible ? math.pi : 0),
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        builder: (context, angle, _) {
          final showFront = angle > math.pi / 2;
          final displayAngle = showFront ? math.pi - angle : angle;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(displayAngle),
            child: Container(
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
                border: Border.all(
                  color: borderColor,
                  width: card.isMatched || isError ? 2.5 : 1.5,
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: !showFront
                        ? const Icon(
                            Icons.help_outline,
                            color: AppColors.primary,
                            size: AppDimensions.iconSize + 8,
                          )
                        : card.isImageCard
                        ? Padding(
                            padding: const EdgeInsets.all(AppDimensions.spaceS),
                            child: KeepColors(
                              child: Container(
                                width: double.infinity,
                                height: double.infinity,
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Image.asset(
                                  card.imageAsset!,
                                  fit: BoxFit.contain,
                                  errorBuilder: (_, __, ___) => FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      card.displayText,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.label,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.all(AppDimensions.spaceS),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                card.displayText,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.label.copyWith(
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                  ),
                  if (card.isMatched)
                    const Positioned(
                      top: 6,
                      right: 6,
                      child: Icon(
                        Icons.check_circle,
                        size: 18,
                        color: AppColors.success,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
