import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/entities/card.dart';
import '../../data/repositories/study_session_repository_impl.dart';
import '../../domain/repositories/study_session_repository.dart';
import '../../domain/services/fsrs_service.dart';
import '../../domain/usecases/get_next_card_usecase.dart';
import '../../domain/usecases/submit_review_usecase.dart';

final studySessionRepositoryProvider = Provider<IStudySessionRepository>((ref) {
  final database = ref.watch(databaseProvider);
  return StudySessionRepositoryImpl(database);
});

final fsrsServiceProvider = Provider<IFSRSService>((ref) {
  return FSRSService();
});

final getNextCardUseCaseProvider = Provider<GetNextCardUseCase>((ref) {
  final repository = ref.watch(studySessionRepositoryProvider);
  return GetNextCardUseCase(repository);
});

final submitReviewUseCaseProvider = Provider<SubmitReviewUseCase>((ref) {
  final repository = ref.watch(studySessionRepositoryProvider);
  final fsrsService = ref.watch(fsrsServiceProvider);
  return SubmitReviewUseCase(repository, fsrsService);
});

final currentCardProvider = StateProvider<Card?>((ref) => null);
final showAnswerProvider = StateProvider<bool>((ref) => false);
final sessionStatsProvider = StateProvider<StudySessionStats>((ref) => StudySessionStats());

class StudySessionStats {
  final int totalCards;
  final int currentIndex;
  final int correctAnswers;
  final int totalReviews;

  StudySessionStats({
    this.totalCards = 0,
    this.currentIndex = 0,
    this.correctAnswers = 0,
    this.totalReviews = 0,
  });

  StudySessionStats copyWith({
    int? totalCards,
    int? currentIndex,
    int? correctAnswers,
    int? totalReviews,
  }) {
    return StudySessionStats(
      totalCards: totalCards ?? this.totalCards,
      currentIndex: currentIndex ?? this.currentIndex,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      totalReviews: totalReviews ?? this.totalReviews,
    );
  }

  double get progress => totalCards > 0 ? currentIndex / totalCards : 0.0;
  double get accuracy => totalReviews > 0 ? correctAnswers / totalReviews : 0.0;
}