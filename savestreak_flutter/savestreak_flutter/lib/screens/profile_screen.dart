import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/streak_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/badge_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<StreakProvider>().state;
    final tier = s.badgeTier;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 96, height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [AppTheme.primary, AppTheme.accent],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primary.withOpacity(0.4),
                  blurRadius: 20, spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 50),
          ),
          const SizedBox(height: 16),
          const Text('Streak Saver',
              style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              )),
          const SizedBox(height: 4),
          Text('$tier Tier',
              style: const TextStyle(color: AppTheme.accent, fontSize: 14)),
          const SizedBox(height: 24),

          // Streak stats
          Row(
            children: [
              Expanded(child: _statBox('🔥 ${s.currentStreak}', 'Current')),
              const SizedBox(width: 12),
              Expanded(child: _statBox('🏆 ${s.longestStreak}', 'Longest')),
              const SizedBox(width: 12),
              Expanded(child: _statBox('⭐ ${s.xp}', 'XP')),
            ],
          ),
          const SizedBox(height: 24),

          // Badges
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Badges',
                style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                )),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16, runSpacing: 16,
            children: [
              BadgeWidget(
                label: 'Bronze',
                xpRequired: 100,
                currentXp: s.xp,
                color: const Color(0xFFCD7F32),
              ),
              BadgeWidget(
                label: 'Silver',
                xpRequired: 500,
                currentXp: s.xp,
                color: const Color(0xFFC0C0C0),
              ),
              BadgeWidget(
                label: 'Gold',
                xpRequired: 1000,
                currentXp: s.xp,
                color: const Color(0xFFFFD54A),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Lifetime savings
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Lifetime savings',
                    style: TextStyle(color: AppTheme.textSecondary)),
                const SizedBox(height: 4),
                Text('₹${s.totalAmount.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 28, fontWeight: FontWeight.w800,
                    )),
                const SizedBox(height: 4),
                Text('${s.totalSaved} successful save actions',
                    style: const TextStyle(color: AppTheme.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statBox(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(value, style: const TextStyle(
              color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }
}
