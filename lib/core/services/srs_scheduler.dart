class SrsScheduler {
  const SrsScheduler._();

  static SrsResult review({
    required int repetitions,
    required int interval,
    required double easeFactor,
    required int quality,
  }) {
    var ef = easeFactor;
    var reps = repetitions;
    var ivl = interval;

    if (quality < 3) {
      reps = 0;
      ivl = 1;
    } else {
      if (reps == 0) {
        ivl = 1;
      } else if (reps == 1) {
        ivl = 3;
      } else {
        ivl = (ivl * ef).round();
      }
      reps += 1;
    }

    ef = ef + (0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02));
    if (ef < 1.3) {
      ef = 1.3;
    }

    return SrsResult(repetitions: reps, interval: ivl, easeFactor: ef);
  }
}

class SrsResult {
  const SrsResult({
    required this.repetitions,
    required this.interval,
    required this.easeFactor,
  });

  final int repetitions;
  final int interval;
  final double easeFactor;
}
