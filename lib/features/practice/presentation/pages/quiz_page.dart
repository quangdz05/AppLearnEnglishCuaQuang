import 'dart:async';

import 'package:flashcard_eng/core/data/models/quiz_question.dart';
import 'package:flashcard_eng/core/data/sources/quiz_source.dart';
import 'package:flashcard_eng/core/services/answer_sound_service.dart';
import 'package:flashcard_eng/core/theme/app_colors.dart';
import 'package:flashcard_eng/core/widgets/app_scaffold.dart';
import 'package:flashcard_eng/core/widgets/gradient_button.dart';
import 'package:flashcard_eng/features/practice/presentation/pages/results_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({this.questionCount = 12, super.key});

  final int questionCount;

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<QuizQuestion> _questions = [];
  int _currentIndex = 0;
  int _selected = -1;
  bool _answered = false;
  int _correctCount = 0;
  final List<String> _errorWords = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    try {
      var questions = await QuizSource.getRandom(count: widget.questionCount)
          .timeout(const Duration(seconds: 8));

      // Fallback: if cache was stale/empty, force-refresh JSON once.
      if (questions.isEmpty) {
        questions = await QuizSource.loadAll(forceRefresh: true)
            .timeout(const Duration(seconds: 8));
        if (questions.isNotEmpty) {
          questions = (questions.toList()..shuffle()).take(widget.questionCount).toList();
        }
      }

      if (!mounted) return;
      setState(() {
        _questions = questions;
        _loading = false;
        _error = questions.isEmpty ? 'No quiz questions found.' : null;
      });
    } on TimeoutException {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Loading quiz timed out. Please tap Retry.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Failed to load quiz questions.';
      });
    }
  }

  QuizQuestion get _current => _questions[_currentIndex];
  double get _progress => (_currentIndex + 1) / _questions.length;

  Future<void> _checkAnswer() async {
    if (_selected < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an option first.')),
      );
      return;
    }

    final isCorrect = _selected == _current.correct;

    setState(() {
      _answered = true;
      if (isCorrect) {
        _correctCount++;
      } else {
        // Extract the word from the question for error tracking
        final q = _current.question;
        final match = RegExp(r'"([^"]+)"').firstMatch(q);
        _errorWords.add(match?.group(1) ?? q);
      }
    });

    await _playAnswerFeedback(isCorrect);
  }

  Future<void> _playAnswerFeedback(bool correct) async {
    try {
      if (correct) {
        await AnswerSoundService.playCorrect();
        await HapticFeedback.lightImpact();
        return;
      }

      await AnswerSoundService.playWrong();
      await HapticFeedback.heavyImpact();
    } catch (_) {
      // Keep the interaction responsive even if a platform cannot play audio.
      if (correct) {
        await HapticFeedback.lightImpact();
      } else {
        await HapticFeedback.heavyImpact();
      }
    }
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selected = -1;
        _answered = false;
      });
    } else {
      // Quiz finished — navigate to results
      final total = _questions.length;
      final score = ((_correctCount / total) * 100).round();
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => ResultsPage(
            score: score,
            total: 100,
            masteredWords: _correctCount,
            errorWords: _errorWords,
          ),
        ),
      );
    }
  }

  void _skipQuestion() {
    final q = _current.question;
    final match = RegExp(r'"([^"]+)"').firstMatch(q);
    _errorWords.add(match?.group(1) ?? 'skipped');
    _nextQuestion();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_error != null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_error!),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: () {
                  setState(() {
                    _loading = true;
                    _error = null;
                  });
                  _loadQuestions();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: AppScaffold(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Text(
                  'Quiz Mode',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: isDark ? Colors.white : AppColors.blue,
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1F2A3A) : AppColors.mutedBlue,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    _current.type.toUpperCase(),
                    style: TextStyle(
                      color: isDark ? Colors.white : AppColors.blueDark,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Progress
            Row(
              children: [
                Text('Session Progress', style: Theme.of(context).textTheme.headlineSmall),
                const Spacer(),
                Text(
                  '${_currentIndex + 1}/${_questions.length}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: isDark ? Colors.white : AppColors.blue,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: _progress,
                minHeight: 12,
                backgroundColor: AppColors.border,
                color: AppColors.blue,
              ),
            ),
            const SizedBox(height: 28),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) {
                final slide = Tween<Offset>(
                  begin: const Offset(0.06, 0),
                  end: Offset.zero,
                ).animate(animation);
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(position: slide, child: child),
                );
              },
              child: Column(
                key: ValueKey(_currentIndex),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Question card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF121212) : Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.06),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: _current.difficulty == 'hard'
                                    ? const Color(0xFFFDE8E8)
                                    : const Color(0xFFE8F5E9),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                _current.difficulty.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: _current.difficulty == 'hard'
                                      ? const Color(0xFFC62828)
                                      : const Color(0xFF2E7D32),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          _current.question,
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Options
                  for (var i = 0; i < _current.options.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _OptionTile(
                        label: String.fromCharCode(65 + i),
                        title: _current.options[i],
                        selected: _selected == i,
                        answered: _answered,
                        isCorrect: i == _current.correct,
                        isDark: isDark,
                        onTap: _answered ? null : () => setState(() => _selected = i),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Action button
            if (!_answered)
              GradientButton(
                label: 'Check Answer',
                onPressed: _checkAnswer,
              )
            else
              GradientButton(
                label: _currentIndex < _questions.length - 1 ? 'Next Question' : 'See Results',
                icon: _currentIndex < _questions.length - 1
                    ? Icons.arrow_forward_rounded
                    : Icons.emoji_events_rounded,
                onPressed: _nextQuestion,
              ),
            const SizedBox(height: 10),
            if (!_answered)
              Center(
                child: TextButton(
                  onPressed: _skipQuestion,
                  child: const Text('Skip question', style: TextStyle(fontSize: 18)),
                ),
              ),

            // Score indicator
            const SizedBox(height: 8),
            Center(
              child: Text(
                'Score: $_correctCount / ${_currentIndex + (_answered ? 1 : 0)}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.title,
    required this.selected,
    required this.answered,
    required this.isCorrect,
    required this.isDark,
    required this.onTap,
  });

  final String label;
  final String title;
  final bool selected;
  final bool answered;
  final bool isCorrect;
  final bool isDark;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Color bgColor = isDark ? const Color(0xFF121212) : Colors.white;
    Color borderColor = Colors.transparent;
    Color labelBg = isDark ? const Color(0xFF2B2B2B) : const Color(0xFFE5E7EB);
    Color labelText = isDark ? Colors.white : AppColors.textPrimary;
    Widget? trailing;

    if (answered) {
      if (isCorrect) {
        bgColor = const Color(0xFFE8F5E9);
        borderColor = const Color(0xFF4CAF50);
        labelBg = const Color(0xFF4CAF50);
        labelText = Colors.white;
        trailing = const Icon(Icons.check_circle, color: Color(0xFF4CAF50));
      } else if (selected && !isCorrect) {
        bgColor = const Color(0xFFFDE8E8);
        borderColor = const Color(0xFFF44336);
        labelBg = const Color(0xFFF44336);
        labelText = Colors.white;
        trailing = const Icon(Icons.cancel, color: Color(0xFFF44336));
      }
    } else if (selected) {
      borderColor = AppColors.blue;
      labelBg = AppColors.blue;
      labelText = Colors.white;
      trailing = const Icon(Icons.check_circle, color: AppColors.blue);
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: borderColor, width: 3),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: labelBg,
              child: Text(
                label,
                style: TextStyle(color: labelText, fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            trailing ?? const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
