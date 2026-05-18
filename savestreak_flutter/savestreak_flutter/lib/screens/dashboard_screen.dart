import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/streak_provider.dart';
import '../providers/expense_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/circular_progress.dart';
import '../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final streak = context.watch<StreakProvider>();
    final expenses = context.watch<ExpenseProvider>();
    final s = streak.state;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primary, AppTheme.accent],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.bolt, color: Colors.white),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Good day,', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
                    Text('Saver', style: TextStyle(color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              CircleAvatar(
                backgroundColor: AppTheme.surfaceElevated,
                child: Text(
                  s.badgeTier == 'Unranked' ? '–' : s.badgeTier[0],
                  style: const TextStyle(color: AppTheme.accent, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Circular progress
          Center(
            child: SizedBox(
              width: 240, height: 240,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AppCircularProgress(
                    progress: streak.monthlyProgress,
                    size: 240,
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Saved this month',
                          style: TextStyle(color: AppTheme.textSecondary)),
                      const SizedBox(height: 6),
                      Text(
                        '₹${s.totalAmount.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 32, fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'of ₹${streak.monthlyTarget.toStringAsFixed(0)}',
                        style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Daily goal banner
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryDeep, AppTheme.primary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(Icons.savings_outlined, color: Colors.white, size: 32),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Daily savings goal',
                          style: TextStyle(color: Colors.white70, fontSize: 13)),
                      Text(
                        '₹${streak.dailyGoal.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22, fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${(streak.dailyProgress * 100).toInt()}%',
                  style: const TextStyle(
                    color: AppTheme.accentSoft, fontSize: 20, fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Mark as saved button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: streak.dailyProgress >= 1
                  ? null
                  : () async {
                      await streak.markSavedToday();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Nice! Streak updated.'),
                          backgroundColor: AppTheme.success,
                        ),
                      );
                    },
              icon: const Icon(Icons.check_circle_outline),
              label: Text(streak.dailyProgress >= 1 ? 'SAVED TODAY' : 'MARK AS SAVED'),
            ),
          ),
          const SizedBox(height: 24),

          // Quick stats
          Row(
            children: [
              Expanded(
                child: StatCard(
                  icon: Icons.local_fire_department,
                  label: 'Streak',
                  value: '${s.currentStreak} days',
                  color: AppTheme.accent,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  icon: Icons.workspace_premium,
                  label: 'XP',
                  value: '${s.xp}',
                  color: AppTheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          StatCard(
            icon: Icons.receipt_long,
            label: 'Auto-tracked spend this month',
            value: '₹${expenses.totalThisMonth.toStringAsFixed(0)}',
            color: AppTheme.danger,
            fullWidth: true,
          ),
          SizedBox(height: math.max(0, MediaQuery.of(context).padding.bottom)),
        ],
      ),
    );
  }
}
