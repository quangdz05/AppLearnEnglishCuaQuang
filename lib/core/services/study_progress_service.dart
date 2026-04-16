import 'dart:convert';

import 'package:flashcard_eng/core/services/srs_scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudyProgressService {
  StudyProgressService._();

  static const _key = 'study_progress_v1';
  static const _historyKey = 'review_history_v1';

  static Future<Map<String, dynamic>> _read() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) {
      return <String, dynamic>{};
    }
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  static Future<void> _write(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(data));
  }

  static String _dayKey(DateTime day) {
    return '${day.year.toString().padLeft(4, '0')}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
  }

  static Future<Map<String, dynamic>> _readHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_historyKey);
    if (raw == null || raw.isEmpty) {
      return <String, dynamic>{};
    }
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  static Future<void> _writeHistory(Map<String, dynamic> history) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_historyKey, jsonEncode(history));
  }

  static Future<void> recordReview(String word, int quality) async {
    final data = await _read();
    final current = (data[word] as Map<String, dynamic>?) ??
        <String, dynamic>{'repetitions': 0, 'interval': 1, 'easeFactor': 2.5, 'mastered': false};

    final result = SrsScheduler.review(
      repetitions: (current['repetitions'] as num?)?.toInt() ?? 0,
      interval: (current['interval'] as num?)?.toInt() ?? 1,
      easeFactor: (current['easeFactor'] as num?)?.toDouble() ?? 2.5,
      quality: quality,
    );

    final next = DateTime.now().add(Duration(days: result.interval)).toIso8601String();

    data[word] = <String, dynamic>{
      'repetitions': result.repetitions,
      'interval': result.interval,
      'easeFactor': result.easeFactor,
      'nextReview': next,
      'mastered': result.repetitions >= 3,
    };

    await _write(data);

    final history = await _readHistory();
    final key = _dayKey(DateTime.now());
    final todayCount = (history[key] as num?)?.toInt() ?? 0;
    history[key] = todayCount + 1;
    await _writeHistory(history);
  }

  static Future<bool> isMastered(String word) async {
    final data = await _read();
    final current = data[word] as Map<String, dynamic>?;
    return (current?['mastered'] as bool?) ?? false;
  }

  static Future<int> reviewedToday() async {
    final history = await _readHistory();
    final key = _dayKey(DateTime.now());
    return (history[key] as num?)?.toInt() ?? 0;
  }

  static Future<int> currentStreak() async {
    final history = await _readHistory();
    var streak = 0;
    var day = DateTime.now();

    while (true) {
      final key = _dayKey(day);
      final count = (history[key] as num?)?.toInt() ?? 0;
      if (count <= 0) {
        break;
      }
      streak += 1;
      day = day.subtract(const Duration(days: 1));
    }

    return streak;
  }

  static Future<List<int>> weeklyProgressLast7Days() async {
    final history = await _readHistory();
    final now = DateTime.now();
    final values = <int>[];

    for (var i = 6; i >= 0; i--) {
      final day = now.subtract(Duration(days: i));
      final key = _dayKey(day);
      values.add((history[key] as num?)?.toInt() ?? 0);
    }

    return values;
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
    await prefs.remove(_historyKey);
  }
}
