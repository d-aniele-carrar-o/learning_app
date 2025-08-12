import '../../../../core/entities/card.dart' as entity;
import '../repositories/study_session_repository.dart';

class GetNextCardUseCase {
  final IStudySessionRepository _repository;

  GetNextCardUseCase(this._repository);

  Future<entity.Card?> call(int deckId) async {
    return await _repository.getNextCard(deckId);
  }
}

class GetCardContentUseCase {
  final IStudySessionRepository _repository;

  GetCardContentUseCase(this._repository);

  Future<Map<String, String>> call(int cardId) async {
    return await _repository.getCardContent(cardId);
  }
}