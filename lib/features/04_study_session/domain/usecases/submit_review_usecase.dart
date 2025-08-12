import '../entities/review_log.dart';
import '../repositories/study_session_repository.dart';
import '../services/fsrs_service.dart';

class SubmitReviewUseCase {
  final IStudySessionRepository _repository;
  final IFSRSService _fsrsService;

  SubmitReviewUseCase(this._repository, this._fsrsService);

  Future<void> call({
    required int cardId,
    required int rating,
    required int durationMs,
  }) async {
    final reviewTime = DateTime.now();
    
    // Get current scheduling state or create initial state for new cards
    var currentState = await _repository.getCardSchedulingState(cardId);
    if (currentState == null) {
      // Create initial state for new card
      await _repository.updateCardSchedulingState(
        _fsrsService.createInitialState(cardId),
      );
      currentState = await _repository.getCardSchedulingState(cardId);
    }

    // Calculate new state using FSRS
    final newState = _fsrsService.calculateNextState(
      currentState: currentState!,
      rating: rating,
      reviewTime: reviewTime,
    );

    // Update scheduling state
    await _repository.updateCardSchedulingState(newState);

    // Log the review
    final reviewLog = ReviewLog(
      cardId: cardId,
      reviewTime: reviewTime,
      rating: rating,
      durationMs: durationMs,
    );
    await _repository.logReview(reviewLog);
  }
}