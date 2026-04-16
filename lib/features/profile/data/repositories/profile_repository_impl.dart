import 'package:flashcard_eng/core/data/sources/vocabulary_source.dart';
import 'package:flashcard_eng/core/services/auth_service.dart';
import 'package:flashcard_eng/core/services/study_progress_service.dart';
import 'package:flashcard_eng/features/profile/domain/entities/profile_overview.dart';
import 'package:flashcard_eng/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  @override
  Future<ProfileOverview> getProfile() async {
    final words = await VocabularySource.loadWords(forceRefresh: true);
    final streak = await StudyProgressService.currentStreak();
    final weekly = await StudyProgressService.weeklyProgressLast7Days();
    final reviewedToday = await StudyProgressService.reviewedToday();
    final mastered = words.where((item) => item.mastered).length;
    final level = (mastered ~/ 5) + 1;
    final name = AuthService.userName.value.trim().isEmpty ? 'Learner' : AuthService.userName.value.trim();

    return ProfileOverview(
      name: name,
      level: level,
      dailyStreak: streak,
      totalCards: words.length,
      cardsPerDay: reviewedToday,
      weeklyProgress: weekly,
    );
  }
}
