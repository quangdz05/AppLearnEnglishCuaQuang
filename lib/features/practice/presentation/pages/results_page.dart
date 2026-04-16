import 'package:flashcard_eng/core/theme/app_colors.dart';
import 'package:flashcard_eng/core/widgets/app_scaffold.dart';
import 'package:flashcard_eng/core/widgets/app_top_bar.dart';
import 'package:flashcard_eng/core/widgets/gradient_button.dart';
import 'package:flutter/material.dart';

class ResultsPage extends StatelessWidget {
  const ResultsPage({
    super.key,
    this.score = 90,
    this.total = 100,
    this.masteredWords = 18,
    this.errorWords = const ['Ephemeral', 'Pernicious'],
  });

  final int score;
  final int total;
  final int masteredWords;
  final List<String> errorWords;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: AppScaffold(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppTopBar(title: 'QlearnE', avatarText: 'A'),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF111111) : Colors.white,
                      borderRadius: BorderRadius.circular(34),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withValues(alpha: 0.15),
                          blurRadius: 30,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.emoji_events_rounded, size: 92, color: AppColors.blue),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'FINAL SCORE',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: isDark ? Colors.white : AppColors.blueDark,
                        ),
                  ),
                  Text(
                    '$score / $total',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: AppColors.blue,
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                          '${((score / total) * 100).round()}% Accuracy',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: AppColors.success,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'You\'ve mastered $masteredWords new words today!',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Text('Words to Review', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1F2A3A) : const Color(0xFFE1EDFF),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${errorWords.length} ERRORS',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : AppColors.blueDark,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < errorWords.length; i++) ...[
              _errorWord(context, errorWords[i], 'Tap Review Errors to practice this word again.'),
              if (i < errorWords.length - 1) const SizedBox(height: 12),
            ],
            const SizedBox(height: 20),
            GradientButton(
              label: 'Review Errors',
              icon: Icons.replay_rounded,
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            const SizedBox(height: 12),
            InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1F2A3A) : const Color(0xFFDDEAFF),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Center(
                  child: Text(
                    'Back to Home',
                    style: TextStyle(
                      color: isDark ? Colors.white : AppColors.blue,
                      fontWeight: FontWeight.w800,
                      fontSize: 30,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _errorWord(BuildContext context, String word, String meaning) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF121212) : const Color(0xFFEAF3FF),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(word, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(meaning, style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
          const Icon(Icons.error_rounded, color: AppColors.blue),
        ],
      ),
    );
  }
}
