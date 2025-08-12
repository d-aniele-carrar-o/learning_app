import '../../../../core/entities/deck.dart';
import '../../../../core/entities/subject.dart';
import '../../../../core/entities/note.dart';
import '../../../../core/entities/card.dart';
import '../repositories/deck_repository.dart';

class CreateDeckUseCase {
  final IDeckRepository _repository;

  CreateDeckUseCase(this._repository);

  Future<int> call({
    required String deckName,
    required int subjectId,
    String? description,
  }) async {
    final deck = Deck(
      subjectId: subjectId,
      name: deckName,
      description: description,
      createdAt: DateTime.now(),
    );
    
    final deckId = await _repository.createDeck(deck);
    
    // Create sample cards for the deck
    await _createSampleCards(deckId);
    
    return deckId;
  }
  
  Future<void> _createSampleCards(int deckId) async {
    try {
      // Create a basic note type and template if they don't exist
      final noteTypeId = await _repository.createBasicNoteType();
      final templateId = await _repository.createBasicCardTemplate(noteTypeId);
      
      // Sample cards data
      final sampleCards = [
        {'front': 'Hello', 'back': 'Hola'},
        {'front': 'Goodbye', 'back': 'Adiós'},
        {'front': 'Thank you', 'back': 'Gracias'},
        {'front': 'Please', 'back': 'Por favor'},
        {'front': 'Yes', 'back': 'Sí'},
      ];
      
      for (final cardData in sampleCards) {
        // Create note
        final note = Note(
          noteTypeId: noteTypeId,
          guid: 'sample_${DateTime.now().millisecondsSinceEpoch}_$deckId',
          createdAt: DateTime.now(),
        );
        final noteId = await _repository.createNote(note);
        
        // Create fields
        await _repository.createField(noteId, 'Front', cardData['front']!);
        await _repository.createField(noteId, 'Back', cardData['back']!);
        
        // Create card
        final card = Card(
          noteId: noteId,
          deckId: deckId,
          templateId: templateId,
          createdAt: DateTime.now(),
        );
        await _repository.createCard(card);
      }
    } catch (e) {
      // Ignore errors in sample card creation
      print('Warning: Could not create sample cards: $e');
    }
  }
}

class CreateSubjectUseCase {
  final IDeckRepository _repository;

  CreateSubjectUseCase(this._repository);

  Future<int> call(String subjectName) async {
    final subject = Subject(
      name: subjectName,
      createdAt: DateTime.now(),
    );
    
    return await _repository.createSubject(subject);
  }
}