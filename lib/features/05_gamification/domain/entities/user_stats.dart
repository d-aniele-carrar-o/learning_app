class UserStats {
  final int totalXp;
  final int currentStreak;
  final int longestStreak;
  final DateTime? lastStudyDate;
  final int cardsReviewed;
  final int cardsLearned;
  final List<Badge> badges;

  const UserStats({
    required this.totalXp,
    required this.currentStreak,
    required this.longestStreak,
    this.lastStudyDate,
    required this.cardsReviewed,
    required this.cardsLearned,
    required this.badges,
  });

  UserStats copyWith({
    int? totalXp,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastStudyDate,
    int? cardsReviewed,
    int? cardsLearned,
    List<Badge>? badges,
  }) {
    return UserStats(
      totalXp: totalXp ?? this.totalXp,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastStudyDate: lastStudyDate ?? this.lastStudyDate,
      cardsReviewed: cardsReviewed ?? this.cardsReviewed,
      cardsLearned: cardsLearned ?? this.cardsLearned,
      badges: badges ?? this.badges,
    );
  }

  int get currentLevel => (totalXp / 1000).floor() + 1;
  int get xpForNextLevel => (currentLevel * 1000) - totalXp;
  double get levelProgress => (totalXp % 1000) / 1000.0;
}

class Badge {
  final String id;
  final String name;
  final String description;
  final String iconPath;
  final BadgeCategory category;
  final DateTime earnedAt;

  const Badge({
    required this.id,
    required this.name,
    required this.description,
    required this.iconPath,
    required this.category,
    required this.earnedAt,
  });
}

enum BadgeCategory {
  consistency,
  volume,
  mastery,
  creation,
}