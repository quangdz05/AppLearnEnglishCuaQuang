import 'dart:convert';

import 'package:flashcard_eng/core/data/models/vocabulary_word.dart';
import 'package:flashcard_eng/core/services/study_progress_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class VocabularySource {
  VocabularySource._();

  static List<VocabularyWord>? _cache;

  static Future<List<VocabularyWord>> loadWords({bool forceRefresh = false}) async {
    if (!forceRefresh && _cache != null) {
      return _cache!;
    }

    try {
      final raw = await rootBundle.loadString('assets/data/oxford_3000_seed.json');
      final List<dynamic> parsed = jsonDecode(raw) as List<dynamic>;
      final loaded = parsed
          .map((item) => Map<String, dynamic>.from(item as Map))
          .map(VocabularyWord.fromJson)
          .toList(growable: false);
      final merged = <VocabularyWord>[];
      for (final word in loaded) {
        final mastered = await StudyProgressService.isMastered(word.word.toLowerCase());
        merged.add(
          VocabularyWord(
            word: word.word,
            phonetic: word.phonetic,
            meaning: word.meaning,
            example: word.example,
            category: word.category,
            mastered: mastered || word.mastered,
          ),
        );
      }
      _cache = merged;
      debugPrint('VocabularySource loaded ${_cache!.length} words from asset JSON.');
    } catch (error, stackTrace) {
      debugPrint('VocabularySource failed to load JSON asset: $error');
      debugPrintStack(stackTrace: stackTrace);
      _cache = const [
        VocabularyWord(
          word: 'resilient',
          phonetic: '/rɪˈzɪliənt/',
          meaning: 'Able to recover quickly from difficulties.',
          example: 'Small teams are often more resilient during change.',
          category: 'Common Verbs',
          mastered: false,
        ),
        VocabularyWord(
          word: 'itinerary',
          phonetic: '/aɪˈtɪnəreri/',
          meaning: 'A plan of a journey including route and stops.',
          example: 'I shared the itinerary before the business trip.',
          category: 'Travel Phrases',
          mastered: false,
        ),
      ];
    }

    return _cache!;
  }

  static void clearCache() {
    _cache = null;
  }
}
