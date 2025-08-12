import '../../../../core/db/database.dart';
import '../../domain/entities/user_stats.dart';
import '../../domain/repositories/gamification_repository.dart';

class GamificationRepositoryImpl implements IGamificationRepository {
  final AppDatabase _db;

  GamificationRepositoryImpl(this._db);

  @override
  Future<UserStats> getUserStats() async {
    // Mock implementation - in real app, this would query user stats from database
    return const UserStats(
      totalXp: 2500,
      currentStreak: 7,
      longestStreak: 15,
      lastStudyDate: null,
      cardsReviewed: 234,
      cardsLearned: 145,
      badges: [],
    );
  }

  @override
  Future<void> updateUserStats(UserStats stats) async {
    // Mock implementation - in real app, this would update user stats in database
  }

  @override
  Future<void> awardXp(int amount) async {
    // Mock implementation - in real app, this would add XP to user's total
  }

  @override
  Future<void> updateStreak() async {
    // Mock implementation - in real app, this would update the user's streak
  }

  @override
  Future<List<Badge>> getAvailableBadges() async {
    // Mock implementation - return sample badges
    return [
      Badge(
        id: 'first_study',
        name: 'First Steps',
        description: 'Complete your first study session',
        iconPath: 'assets/badges/first_study.png',
        category: BadgeCategory.consistency,
        earnedAt: DateTime.now(),
      ),
      Badge(
        id: 'week_streak',
        name: 'Week Warrior',
        description: 'Study for 7 consecutive days',
        iconPath: 'assets/badges/week_streak.png',
        category: BadgeCategory.consistency,
        earnedAt: DateTime.now(),
      ),
    ];
  }
}