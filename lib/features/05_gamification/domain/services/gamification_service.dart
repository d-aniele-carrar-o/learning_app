import '../entities/user_stats.dart';

abstract class IGamificationService {
  Future<UserStats> getUserStats();
  Future<UserStats> updateXp(int xpGained);
  Future<UserStats> updateStreak();
  Future<List<Badge>> checkForNewBadges(UserStats stats);
  int calculateXpForReview(int rating, int difficulty);
}

class GamificationService implements IGamificationService {
  @override
  Future<UserStats> getUserStats() async {
    // Mock implementation - would fetch from database
    return const UserStats(
      totalXp: 2500,
      currentStreak: 7,
      longestStreak: 15,
      lastStudyDate: null,
      cardsReviewed: 150,
      cardsLearned: 45,
      badges: [],
    );
  }

  @override
  Future<UserStats> updateXp(int xpGained) async {
    final currentStats = await getUserStats();
    return currentStats.copyWith(
      totalXp: currentStats.totalXp + xpGained,
    );
  }

  @override
  Future<UserStats> updateStreak() async {
    final currentStats = await getUserStats();
    final now = DateTime.now();
    final lastStudy = currentStats.lastStudyDate;
    
    int newStreak = currentStats.currentStreak;
    
    if (lastStudy == null || _isDifferentDay(lastStudy, now)) {
      if (lastStudy != null && _isConsecutiveDay(lastStudy, now)) {
        newStreak++;
      } else if (lastStudy != null && !_isSameDay(lastStudy, now)) {
        newStreak = 1;
      }
    }
    
    return currentStats.copyWith(
      currentStreak: newStreak,
      longestStreak: newStreak > currentStats.longestStreak 
          ? newStreak 
          : currentStats.longestStreak,
      lastStudyDate: now,
    );
  }

  @override
  Future<List<Badge>> checkForNewBadges(UserStats stats) async {
    final newBadges = <Badge>[];
    
    // Check streak badges
    if (stats.currentStreak == 7) {
      newBadges.add(_createBadge('week_streak', '7-Day Streak', BadgeCategory.consistency));
    }
    if (stats.currentStreak == 30) {
      newBadges.add(_createBadge('month_streak', '30-Day Streak', BadgeCategory.consistency));
    }
    
    // Check volume badges
    if (stats.cardsReviewed == 100) {
      newBadges.add(_createBadge('hundred_reviews', '100 Cards Reviewed', BadgeCategory.volume));
    }
    
    return newBadges;
  }

  @override
  int calculateXpForReview(int rating, int difficulty) {
    int baseXp = 10;
    double difficultyMultiplier = difficulty / 5.0;
    double ratingMultiplier = rating / 4.0;
    
    return (baseXp * difficultyMultiplier * ratingMultiplier).round();
  }

  Badge _createBadge(String id, String name, BadgeCategory category) {
    return Badge(
      id: id,
      name: name,
      description: 'Earned for $name',
      iconPath: 'assets/badges/$id.png',
      category: category,
      earnedAt: DateTime.now(),
    );
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
           date1.month == date2.month &&
           date1.day == date2.day;
  }

  bool _isDifferentDay(DateTime date1, DateTime date2) {
    return !_isSameDay(date1, date2);
  }

  bool _isConsecutiveDay(DateTime lastDate, DateTime currentDate) {
    final difference = currentDate.difference(lastDate).inDays;
    return difference == 1;
  }
}