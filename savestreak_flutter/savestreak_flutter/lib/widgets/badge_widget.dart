import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BadgeWidget extends StatelessWidget {
  final String label;
  final int xpRequired;
  final int currentXp;
  final Color color;

  const BadgeWidget({
    super.key,
    required this.label,
    required this.xpRequired,
    required this.currentXp,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final unlocked = currentXp >= xpRequired;
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: unlocked ? color : AppTheme.surfaceElevated,
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 56, height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: unlocked ? color.withOpacity(0.18) : AppTheme.surfaceElevated,
            ),
            child: Icon(
              Icons.shield_outlined,
              color: unlocked ? color : AppTheme.textSecondary,
              size: 30,
            ),
          ),
          const SizedBox(height: 8),
          Text(label,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: unlocked ? AppTheme.textPrimary : AppTheme.textSecondary,
              )),
          const SizedBox(height: 2),
          Text('${xpRequired} XP',
              style: const TextStyle(color: AppTheme.textSecondary, fontSize: 11)),
        ],
      ),
    );
  }
}
