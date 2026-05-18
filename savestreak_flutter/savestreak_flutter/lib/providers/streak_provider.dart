import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';

import '../models/streak.dart';
import '../services/database_service.dart';

class StreakProvider extends ChangeNotifier {
  StreakState _state = StreakState.initial();
  StreakState get state => _state;

  // Tunable goals
  double dailyGoal = 100.0;
  double monthlyTarget = 3000.0;

  /// Daily goal progress 0..1
  double get dailyProgress {
    if (_state.lastSavedDate == null) return 0;
    final now = DateTime.now();
    final last = _state.lastSavedDate!;
    final sameDay = now.year == last.year && now.month == last.month && now.day == last.day;
    return sameDay ? 1.0 : 0.0;
  }

  /// Monthly progress 0..1 based on cumulative amount
  double get monthlyProgress =>
      (_state.totalAmount / monthlyTarget).clamp(0.0, 1.0);

  Future<void> load() async {
    final db = await DatabaseService.instance.database;
    final rows = await db.query('streak', where: 'id = ?', whereArgs: [1]);
    if (rows.isEmpty) return;
    final r = rows.first;
    _state = StreakState(
      currentStreak: r['current_streak'] as int,
      longestStreak: r['longest_streak'] as int,
      totalSaved: r['total_saved'] as int,
      totalAmount: (r['total_amount'] as num).toDouble(),
      xp: r['xp'] as int,
      lastSavedDate: r['last_saved_date'] == null
          ? null
          : DateTime.parse(r['last_saved_date'] as String),
    );
    notifyListeners();
  }

  /// User pressed "Mark as Saved" for today.
  Future<void> markSavedToday({double? amount}) async {
    final saveAmount = amount ?? dailyGoal;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Already saved today? Skip.
    if (_state.lastSavedDate != null) {
      final last = _state.lastSavedDate!;
      final lastDay = DateTime(last.year, last.month, last.day);
      if (lastDay.isAtSameMomentAs(today)) return;

      final diffDays = today.difference(lastDay).inDays;
      final newStreak = diffDays == 1 ? _state.currentStreak + 1 : 1;
      _state = _state.copyWith(
        currentStreak: newStreak,
        longestStreak:
            newStreak > _state.longestStreak ? newStreak : _state.longestStreak,
        totalSaved: _state.totalSaved + 1,
        totalAmount: _state.totalAmount + saveAmount,
        xp: _state.xp + 25,
        lastSavedDate: now,
      );
    } else {
      _state = _state.copyWith(
        currentStreak: 1,
        longestStreak: _state.longestStreak < 1 ? 1 : _state.longestStreak,
        totalSaved: _state.totalSaved + 1,
        totalAmount: _state.totalAmount + saveAmount,
        xp: _state.xp + 25,
        lastSavedDate: now,
      );
    }

    await _persist();
    notifyListeners();
  }

  Future<void> reset() async {
    _state = StreakState.initial();
    await _persist();
    notifyListeners();
  }

  Future<void> _persist() async {
    final db = await DatabaseService.instance.database;
    await db.update(
      'streak',
      {
        'current_streak': _state.currentStreak,
        'longest_streak': _state.longestStreak,
        'total_saved': _state.totalSaved,
        'total_amount': _state.totalAmount,
        'xp': _state.xp,
        'last_saved_date': _state.lastSavedDate?.toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [1],
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
