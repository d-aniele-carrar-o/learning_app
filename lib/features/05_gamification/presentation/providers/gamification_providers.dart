import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/providers.dart';
import '../../data/repositories/gamification_repository_impl.dart';
import '../../domain/entities/user_stats.dart';
import '../../domain/repositories/gamification_repository.dart';
import '../../domain/usecases/get_user_stats_usecase.dart';

final gamificationRepositoryProvider = Provider<IGamificationRepository>((ref) {
  final database = ref.watch(databaseProvider);
  return GamificationRepositoryImpl(database);
});

final getUserStatsUseCaseProvider = Provider<GetUserStatsUseCase>((ref) {
  final repository = ref.watch(gamificationRepositoryProvider);
  return GetUserStatsUseCase(repository);
});

final userStatsProvider = FutureProvider<UserStats>((ref) async {
  final useCase = ref.watch(getUserStatsUseCaseProvider);
  return await useCase();
});

final dailyXpGoalProvider = StateProvider<int>((ref) => 100);
final currentDailyXpProvider = StateProvider<int>((ref) => 45);