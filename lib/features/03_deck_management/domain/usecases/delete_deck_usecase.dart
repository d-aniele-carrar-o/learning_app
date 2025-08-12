import '../repositories/deck_repository.dart';

class DeleteDeckUseCase {
  final IDeckRepository _repository;

  DeleteDeckUseCase(this._repository);

  Future<void> call(int deckId) async {
    await _repository.deleteDeck(deckId);
  }
}