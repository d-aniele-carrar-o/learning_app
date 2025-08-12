import '../../../../core/entities/deck.dart' as entity;
import '../../../../core/entities/subject.dart' as entity;
import '../../../../core/entities/note.dart' as entity;
import '../../../../core/entities/card.dart' as entity;

abstract class IDeckRepository {
  Future<List<entity.Deck>> getAllDecks();
  Future<List<entity.Deck>> getDecksBySubject(int subjectId);
  Future<entity.Deck?> getDeckById(int id);
  Future<int> createDeck(entity.Deck deck);
  Future<void> updateDeck(entity.Deck deck);
  Future<void> deleteDeck(int id);
  Future<List<entity.Subject>> getAllSubjects();
  Future<int> createSubject(entity.Subject subject);
  Future<int> createBasicNoteType();
  Future<int> createBasicCardTemplate(int noteTypeId);
  Future<int> createNote(entity.Note note);
  Future<void> createField(int noteId, String fieldName, String content);
  Future<int> createCard(entity.Card card);
  Future<void> createInitialSchedulingState(int cardId);
}