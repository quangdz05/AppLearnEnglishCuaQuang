import 'package:flashcard_eng/app/app_dependencies.dart';
import 'package:flashcard_eng/features/home/presentation/pages/home_page.dart';
import 'package:flashcard_eng/features/practice/presentation/pages/practice_page.dart';
import 'package:flashcard_eng/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter/material.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  late final AppDependencies _dependencies;

  @override
  void initState() {
    super.initState();
    _dependencies = AppDependencies.create();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pages = [
      const HomePage(),
      const PracticePage(),
      ProfilePage(repository: _dependencies.profileRepository),
    ];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        backgroundColor: isDark ? const Color(0xFF0B0B0B) : Colors.white,
        indicatorColor: isDark ? const Color(0xFF1F2A3A) : const Color(0xFFDDEAFF),
        onDestinationSelected: (value) {
          setState(() {
            _index = value;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.fitness_center_rounded), label: 'Practice'),
          NavigationDestination(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}
