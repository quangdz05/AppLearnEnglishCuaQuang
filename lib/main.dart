import 'app/app.dart';
import 'package:flashcard_eng/core/services/auth_service.dart';
import 'package:flashcard_eng/core/services/theme_service.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ThemeService.load();
  await AuthService.load();
  runApp(const FlashLearnApp());
}
