import '../../../../core/entities/deck.dart';
import '../repositories/deck_repository.dart';

class GetDecksUseCase {
  final IDeckRepository _repository;

  GetDecksUseCase(this._repository);

  Future<List<Deck>> call() async {
    return await _repository.getAllDecks();
  }
}

class GetDecksBySubjectUseCase {
  final IDeckRepository _repository;

  GetDecksBySubjectUseCase(this._repository);

  Future<List<Deck>> call(int subjectId) async {
    return await _repository.getDecksBySubject(subjectId);
  }
}