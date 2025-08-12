import '../entities/user_stats.dart';

abstract class IGamificationRepository {
  Future<UserStats> getUserStats();
  Future<void> updateUserStats(UserStats stats);
  Future<void> awardXp(int amount);
  Future<void> updateStreak();
  Future<List<Badge>> getAvailableBadges();
}