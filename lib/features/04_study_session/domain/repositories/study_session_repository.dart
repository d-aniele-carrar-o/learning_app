import '../../../../core/entities/card.dart' as entity;
import '../entities/card_state.dart' as domain;
import '../entities/review_log.dart' as entity;

abstract class IStudySessionRepository {
  Future<List<entity.Card>> getDueCards(int deckId);
  Future<entity.Card?> getNextCard(int deckId);
  Future<domain.CardSchedulingState?> getCardSchedulingState(int cardId);
  Future<void> updateCardSchedulingState(domain.CardSchedulingState state);
  Future<void> logReview(entity.ReviewLog reviewLog);
  Future<Map<String, String>> getCardContent(int cardId);
  Future<int> getDueCardCount(int deckId);
  Future<int> getNewCardCount(int deckId);
}