class StreakState {
  final int currentStreak;
  final int longestStreak;
  final int totalSaved;     // count of save actions
  final double totalAmount; // cumulative rupees saved
  final int xp;
  final DateTime? lastSavedDate;

  const StreakState({
    required this.currentStreak,
    required this.longestStreak,
    required this.totalSaved,
    required this.totalAmount,
    required this.xp,
    required this.lastSavedDate,
  });

  factory StreakState.initial() => const StreakState(
        currentStreak: 0,
        longestStreak: 0,
        totalSaved: 0,
        totalAmount: 0,
        xp: 0,
        lastSavedDate: null,
      );

  StreakState copyWith({
    int? currentStreak,
    int? longestStreak,
    int? totalSaved,
    double? totalAmount,
    int? xp,
    DateTime? lastSavedDate,
  }) =>
      StreakState(
        currentStreak: currentStreak ?? this.currentStreak,
        longestStreak: longestStreak ?? this.longestStreak,
        totalSaved: totalSaved ?? this.totalSaved,
        totalAmount: totalAmount ?? this.totalAmount,
        xp: xp ?? this.xp,
        lastSavedDate: lastSavedDate ?? this.lastSavedDate,
      );

  /// Badge tier derived from XP.
  String get badgeTier {
    if (xp >= 1000) return 'Gold';
    if (xp >= 500) return 'Silver';
    if (xp >= 100) return 'Bronze';
    return 'Unranked';
  }
}
