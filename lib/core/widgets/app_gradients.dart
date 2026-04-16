import 'package:flashcard_eng/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppGradients {
  const AppGradients._();

  static const LinearGradient primary = LinearGradient(
    colors: [AppColors.blueDark, AppColors.blue, AppColors.blueLight],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient pale = LinearGradient(
    colors: [Color(0xFFF7FBFF), Color(0xFFEAF3FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
