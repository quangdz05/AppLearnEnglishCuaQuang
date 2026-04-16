class VocabularyWord {
  const VocabularyWord({
    required this.word,
    required this.phonetic,
    required this.meaning,
    required this.example,
    required this.category,
    required this.mastered,
  });

  final String word;
  final String phonetic;
  final String meaning;
  final String example;
  final String category;
  final bool mastered;

  factory VocabularyWord.fromJson(Map<String, dynamic> json) {
    return VocabularyWord(
      word: json['word'] as String,
      phonetic: json['phonetic'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
      example: json['example'] as String? ?? '',
      category: json['category'] as String? ?? 'General',
      mastered: json['mastered'] as bool? ?? false,
    );
  }
}
