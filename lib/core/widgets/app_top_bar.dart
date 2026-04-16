import 'package:flashcard_eng/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTopBar extends StatelessWidget {
  const AppTopBar({
    required this.title,
    required this.avatarText,
    super.key,
    this.leading,
    this.onLeadingTap,
    this.onAvatarTap,
  });

  final String title;
  final String avatarText;
  final Widget? leading;
  final VoidCallback? onLeadingTap;
  final VoidCallback? onAvatarTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : AppColors.blue;
    final iconColor = isDark ? Colors.white : AppColors.blue;

    return Row(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onLeadingTap,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: leading ??
                Icon(
                  Icons.menu,
                  color: iconColor,
                  size: 28,
                ),
          ),
        ),
        const SizedBox(width: 14),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: titleColor,
              ),
        ),
        const Spacer(),
        InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onAvatarTap,
          child: CircleAvatar(
            radius: 23,
            backgroundColor: AppColors.blueDark,
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: Text(
                avatarText,
                style: const TextStyle(
                  color: AppColors.blueDark,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
