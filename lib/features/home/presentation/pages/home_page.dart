import 'dart:math';

import 'package:flashcard_eng/core/data/models/vocabulary_word.dart';
import 'package:flashcard_eng/core/data/sources/vocabulary_source.dart';
import 'package:flashcard_eng/core/services/tts_service.dart';
import 'package:flashcard_eng/core/theme/app_colors.dart';
import 'package:flashcard_eng/core/widgets/app_scaffold.dart';
import 'package:flashcard_eng/core/widgets/app_top_bar.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<VocabularyWord>> _future;
  late final PageController _pageController;

  final Set<String> _flippedWords = <String>{};
  String _query = '';
  int _cardIndex = 0;
  bool _shuffleEnabled = false;
  int _shuffleSeed = DateTime.now().microsecondsSinceEpoch;

  @override
  void initState() {
    super.initState();
    _future = VocabularySource.loadWords(forceRefresh: true);
    _pageController = PageController(viewportFraction: 0.92);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _retry() {
    setState(() {
      _future = VocabularySource.loadWords(forceRefresh: true);
    });
  }

  void _resetToFirstCard() {
    _cardIndex = 0;
    if (_pageController.hasClients) {
      _pageController.jumpToPage(0);
    }
  }

  List<VocabularyWord> _buildDisplayWords(List<VocabularyWord> words) {
    final filteredWords = words.where((word) {
      if (_query.isEmpty) {
        return true;
      }

      final query = _query.toLowerCase();
      return word.word.toLowerCase().contains(query) ||
          word.meaning.toLowerCase().contains(query) ||
          word.category.toLowerCase().contains(query);
    }).toList();

    if (!_shuffleEnabled) {
      return filteredWords;
    }

    final shuffledWords = List<VocabularyWord>.from(filteredWords);
    shuffledWords.shuffle(Random(_shuffleSeed));
    return shuffledWords;
  }

  Future<void> _speakWord(String word) async {
    final success = await TtsService.speakWord(word);
    if (!mounted || success) {
      return;
    }

    final message = TtsService.lastError ?? 'Cannot pronounce this word now.';
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  void _toggleShuffle() {
    setState(() {
      _shuffleEnabled = !_shuffleEnabled;
      _shuffleSeed = DateTime.now().microsecondsSinceEpoch;
      _resetToFirstCard();
    });
  }

  void _reshuffle() {
    setState(() {
      _shuffleSeed = DateTime.now().microsecondsSinceEpoch;
      _resetToFirstCard();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return FutureBuilder<List<VocabularyWord>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Cannot load vocabulary cards.'),
                const SizedBox(height: 10),
                FilledButton(onPressed: _retry, child: const Text('Retry')),
              ],
            ),
          );
        }

        final displayWords = _buildDisplayWords(snapshot.data!);
        if (_cardIndex >= displayWords.length && displayWords.isNotEmpty) {
          _cardIndex = 0;
        }

        return AppScaffold(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppTopBar(title: 'QlearnE', avatarText: 'A'),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0E4DA9), Color(0xFF1D67D1), Color(0xFF62B7F6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.blue.withValues(alpha: 0.25),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Vocabulary Cards',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap card to flip, tap speaker to pronounce.',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.95),
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: Colors.white.withValues(alpha: 0.14),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                          ),
                          child: Text(
                            '${displayWords.length} words in view',
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                        const Spacer(),
                        FilledButton.tonalIcon(
                          onPressed: _toggleShuffle,
                          icon: Icon(
                            Icons.shuffle_rounded,
                            color: _shuffleEnabled
                                ? (isDark ? Colors.white : AppColors.blueDark)
                                : (isDark ? Colors.white70 : AppColors.textSecondary),
                          ),
                          label: Text(_shuffleEnabled ? 'Shuffled' : 'Shuffle'),
                          style: FilledButton.styleFrom(
                            backgroundColor: isDark ? const Color(0xFF1A1A1A) : Colors.white,
                            foregroundColor: isDark ? Colors.white : AppColors.blueDark,
                          ),
                        ),
                        if (_shuffleEnabled) ...[
                          const SizedBox(width: 8),
                          IconButton.filledTonal(
                            onPressed: _reshuffle,
                            icon: const Icon(Icons.refresh_rounded),
                            style: IconButton.styleFrom(
                              backgroundColor: isDark ? const Color(0xFF1A1A1A) : Colors.white,
                              foregroundColor: isDark ? Colors.white : AppColors.blueDark,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                onChanged: (value) {
                  setState(() {
                    _query = value.trim();
                    _flippedWords.clear();
                    _resetToFirstCard();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search word, meaning, category...',
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: isDark ? Colors.white70 : AppColors.blue,
                  ),
                  filled: true,
                  fillColor: isDark ? const Color(0xFF141414) : Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (displayWords.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      'No vocabulary matches your search.',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                ),
              if (displayWords.isNotEmpty) ...[
                SizedBox(
                  height: 380,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: displayWords.length,
                    onPageChanged: (value) {
                      setState(() => _cardIndex = value);
                    },
                    itemBuilder: (context, index) {
                      final word = displayWords[index];
                      final isFlipped = _flippedWords.contains(word.word);

                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: _VocabularyFlipCard(
                          word: word,
                          isFlipped: isFlipped,
                          isDark: isDark,
                          onToggle: () {
                            setState(() {
                              if (isFlipped) {
                                _flippedWords.remove(word.word);
                              } else {
                                _flippedWords.add(word.word);
                              }
                            });
                          },
                          onSpeak: () => _speakWord(word.word),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    '${_cardIndex + 1}/${displayWords.length}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                const SizedBox(height: 10),
                _CompactPageIndicator(
                  total: displayWords.length,
                  activeIndex: _cardIndex,
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _VocabularyFlipCard extends StatelessWidget {
  const _VocabularyFlipCard({
    required this.word,
    required this.isFlipped,
    required this.isDark,
    required this.onToggle,
    required this.onSpeak,
  });

  final VocabularyWord word;
  final bool isFlipped;
  final bool isDark;
  final VoidCallback onToggle;
  final VoidCallback onSpeak;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: isFlipped ? 1 : 0),
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeInOut,
        builder: (context, value, child) {
          final angle = value * pi;
          final showBack = angle > (pi / 2);

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: showBack
                    ? const LinearGradient(
                        colors: [Color(0xFF0B3D84), Color(0xFF145CC2)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : (isDark
                        ? const LinearGradient(
                            colors: [Color(0xFF101010), Color(0xFF1A1A1A)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : const LinearGradient(
                            colors: [Color(0xFFFFFFFF), Color(0xFFF2F7FF)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )),
                border: Border.all(color: showBack ? const Color(0xFF1C6FDB) : AppColors.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()..rotateY(showBack ? pi : 0),
                child: showBack
                    ? _CardBack(word: word)
                    : _CardFront(
                        word: word,
                        isDark: isDark,
                        onSpeak: onSpeak,
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CardFront extends StatelessWidget {
  const _CardFront({
    required this.word,
    required this.isDark,
    required this.onSpeak,
  });

  final VocabularyWord word;
  final bool isDark;
  final VoidCallback onSpeak;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                word.word,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: isDark ? Colors.white : AppColors.blueDark,
                    ),
              ),
            ),
            IconButton.filledTonal(
              onPressed: onSpeak,
              icon: const Icon(Icons.volume_up_rounded),
              style: IconButton.styleFrom(
                backgroundColor: isDark ? const Color(0xFF233041) : AppColors.mutedBlue,
                foregroundColor: isDark ? Colors.white : AppColors.blueDark,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: word.mastered ? const Color(0xFFE8F5E9) : const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                word.mastered ? 'Mastered' : 'Learning',
                style: TextStyle(
                  color: word.mastered ? const Color(0xFF2E7D32) : const Color(0xFFB26A00),
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        if (word.phonetic.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            '/${word.phonetic}/',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: isDark ? const Color(0xFF9EC9FF) : AppColors.blue,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
        const Spacer(),
        Text(
          'Tap to flip',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: isDark ? Colors.white70 : AppColors.textSecondary,
                fontWeight: FontWeight.w700,
              ),
        ),
      ],
    );
  }
}

class _CardBack extends StatelessWidget {
  const _CardBack({required this.word});

  final VocabularyWord word;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            word.category,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          word.meaning,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
        ),
        if (word.example.isNotEmpty) ...[
          const SizedBox(height: 18),
          Text(
            'Example',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            word.example,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                ),
          ),
        ],
        const Spacer(),
        Text(
          'Tap to flip back',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.85),
                fontWeight: FontWeight.w700,
              ),
        ),
      ],
    );
  }
}

class _CompactPageIndicator extends StatelessWidget {
  const _CompactPageIndicator({
    required this.total,
    required this.activeIndex,
  });

  final int total;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    const visibleCount = 7;
    final count = total < visibleCount ? total : visibleCount;

    var start = activeIndex - (count ~/ 2);
    if (start < 0) {
      start = 0;
    }
    if (start + count > total) {
      start = total - count;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (offset) {
        final index = start + offset;
        final isActive = index == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? AppColors.blue : AppColors.border,
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }
}
