class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.type,
    required this.question,
    required this.options,
    required this.correct,
    required this.difficulty,
  });

  final int id;
  final String type;
  final String question;
  final List<String> options;
  final int correct;
  final String difficulty;

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['id'] as int,
      type: json['type'] as String? ?? 'meaning',
      question: json['question'] as String,
      options: (json['options'] as List<dynamic>).map((e) => e.toString()).toList(),
      correct: json['correct'] as int,
      difficulty: json['difficulty'] as String? ?? 'medium',
    );
  }
}
