import 'package:flashcard_eng/app/app_shell.dart';
import 'package:flashcard_eng/core/services/auth_service.dart';
import 'package:flashcard_eng/core/services/theme_service.dart';
import 'package:flashcard_eng/core/theme/app_theme.dart';
import 'package:flashcard_eng/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';

class FlashLearnApp extends StatelessWidget {
  const FlashLearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeService.themeMode,
      builder: (context, mode, _) {
        return ValueListenableBuilder<bool>(
          valueListenable: AuthService.isLoggedIn,
          builder: (context, loggedIn, childWidget) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'QlearnE',
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: mode,
              builder: (context, child) {
                final media = MediaQuery.of(context);
                return MediaQuery(
                  data: media.copyWith(textScaler: TextScaler.noScaling),
                  child: child ?? const SizedBox.shrink(),
                );
              },
              home: loggedIn ? const AppShell() : const LoginPage(),
            );
          },
        );
      },
    );
  }
}
