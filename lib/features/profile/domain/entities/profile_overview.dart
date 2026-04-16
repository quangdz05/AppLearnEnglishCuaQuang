class ProfileOverview {
  const ProfileOverview({
    required this.name,
    required this.level,
    required this.dailyStreak,
    required this.totalCards,
    required this.cardsPerDay,
    required this.weeklyProgress,
  });

  final String name;
  final int level;
  final int dailyStreak;
  final int totalCards;
  final int cardsPerDay;
  final List<int> weeklyProgress;
}
