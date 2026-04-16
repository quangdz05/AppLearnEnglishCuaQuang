import 'package:flashcard_eng/core/theme/app_colors.dart';
import 'package:flashcard_eng/core/services/auth_service.dart';
import 'package:flashcard_eng/core/widgets/app_scaffold.dart';
import 'package:flashcard_eng/core/widgets/app_top_bar.dart';
import 'package:flashcard_eng/core/services/study_progress_service.dart';
import 'package:flashcard_eng/core/services/theme_service.dart';
import 'package:flashcard_eng/features/profile/domain/entities/profile_overview.dart';
import 'package:flashcard_eng/features/profile/domain/repositories/profile_repository.dart';
import 'package:flashcard_eng/features/profile/domain/usecases/get_profile_overview.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({required this.repository, super.key});

  final ProfileRepository repository;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final GetProfileOverview _useCase;
  late Future<ProfileOverview> _future;

  @override
  void initState() {
    super.initState();
    _useCase = GetProfileOverview(widget.repository);
    _future = _useCase();
  }

  void _retry() {
    setState(() {
      _future = _useCase();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ProfileOverview>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Cannot load profile.'),
                const SizedBox(height: 10),
                FilledButton(onPressed: _retry, child: const Text('Retry')),
              ],
            ),
          );
        }

        final data = snapshot.data!;
        final avatarText = data.name.isEmpty ? 'U' : data.name.trim().substring(0, 1).toUpperCase();

        return AppScaffold(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTopBar(
                title: 'QlearnE',
                avatarText: avatarText,
                onLeadingTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Menu feature will be added soon.')),
                  );
                },
              ),
              const SizedBox(height: 24),
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 64,
                      backgroundColor: AppColors.blue,
                      child: CircleAvatar(
                        radius: 60,
                        child: Text(avatarText, style: const TextStyle(fontSize: 44)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(data.name, style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900)),
                    Text(
                      'Keep learning every day',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Theme.of(context).brightness == Brightness.dark
                                ? Colors.white
                                : AppColors.blueDark,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text('Settings', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 10),
              _settingTile(
                context,
                'Daily Goal',
                'Adjust your daily study target',
                Icons.adjust_rounded,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Daily goal settings opened.')),
                  );
                },
              ),
              _settingTile(
                context,
                'Notification Settings',
                'Reminders and app alerts',
                Icons.notifications_rounded,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Notification settings opened.')),
                  );
                },
              ),
              _settingTile(
                context,
                'Dark Mode',
                'System default',
                Icons.dark_mode_rounded,
                trailing: ValueListenableBuilder<ThemeMode>(
                  valueListenable: ThemeService.themeMode,
                  builder: (context, mode, _) {
                    return Switch(
                      value: mode == ThemeMode.dark,
                      onChanged: (_) {
                        ThemeService.toggle();
                      },
                    );
                  },
                ),
                onTap: () {
                  ThemeService.toggle();
                },
              ),
              const SizedBox(height: 16),
              InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () async {
                  await StudyProgressService.clearAll();
                  await AuthService.logout();
                  if (!context.mounted) {
                    return;
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Progress cleared and logged out successfully.')),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(colors: [Color(0xFFB80918), Color(0xFFE82530)]),
                  ),
                  child: const Center(
                    child: Text(
                      'Log Out',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 30),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _settingTile(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon, {
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF111111) : Colors.white,
          border: Border(
            bottom: BorderSide(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.transparent,
            ),
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: isDark ? const Color(0xFF1F2A3A) : const Color(0xFFDCE9FB),
              child: Icon(icon, color: isDark ? Colors.white : AppColors.blue),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : null,
                        ),
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: isDark ? Colors.white70 : null,
                        ),
                  ),
                ],
              ),
            ),
            trailing ?? Icon(Icons.chevron_right_rounded, color: isDark ? Colors.white : null),
          ],
        ),
      ),
    );
  }
}
