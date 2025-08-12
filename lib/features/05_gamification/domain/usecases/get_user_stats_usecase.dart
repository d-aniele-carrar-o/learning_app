import '../entities/user_stats.dart';
import '../repositories/gamification_repository.dart';

class GetUserStatsUseCase {
  final IGamificationRepository _repository;

  GetUserStatsUseCase(this._repository);

  Future<UserStats> call() async {
    return await _repository.getUserStats();
  }
}

class AwardXpUseCase {
  final IGamificationRepository _repository;

  AwardXpUseCase(this._repository);

  Future<void> call(int amount) async {
    await _repository.awardXp(amount);
  }
}

class UpdateStreakUseCase {
  final IGamificationRepository _repository;

  UpdateStreakUseCase(this._repository);

  Future<void> call() async {
    await _repository.updateStreak();
  }
}