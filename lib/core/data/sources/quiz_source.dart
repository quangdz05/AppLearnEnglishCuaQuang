import 'dart:convert';
import 'dart:math';

import 'package:flashcard_eng/core/data/models/quiz_question.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class QuizSource {
  QuizSource._();

  static List<QuizQuestion>? _cache;

  /// Load all quiz questions from the asset JSON file.
  static Future<List<QuizQuestion>> loadAll({bool forceRefresh = false}) async {
    if (!forceRefresh && _cache != null) {
      return _cache!;
    }

    try {
      final raw = await rootBundle.loadString('assets/data/quiz_questions.json');
      final List<dynamic> parsed = jsonDecode(raw) as List<dynamic>;
      _cache = parsed
          .map((item) => Map<String, dynamic>.from(item as Map))
          .map(QuizQuestion.fromJson)
          .toList(growable: false);
      debugPrint('QuizSource loaded ${_cache!.length} questions.');
    } catch (error, stackTrace) {
      debugPrint('QuizSource failed to load JSON: $error');
      debugPrintStack(stackTrace: stackTrace);
      _cache = const [];
    }

    return _cache!;
  }

  /// Get [count] random questions, optionally filtered by [type] and [difficulty].
  static Future<List<QuizQuestion>> getRandom({
    int count = 10,
    String? type,
    String? difficulty,
  }) async {
    final all = await loadAll();
    var filtered = all.toList();

    if (type != null) {
      filtered = filtered.where((q) => q.type == type).toList();
    }
    if (difficulty != null) {
      filtered = filtered.where((q) => q.difficulty == difficulty).toList();
    }

    filtered.shuffle(Random());
    return filtered.take(count).toList();
  }

  /// Get questions by [type]: meaning, synonym, antonym, fill_blank, definition.
  static Future<List<QuizQuestion>> getByType(String type, {int count = 10}) async {
    return getRandom(count: count, type: type);
  }

  static void clearCache() {
    _cache = null;
  }
}
