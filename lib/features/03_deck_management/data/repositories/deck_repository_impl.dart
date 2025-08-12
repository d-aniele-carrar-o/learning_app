import '../../../../core/db/database.dart';
import '../../../../core/entities/deck.dart' as entity;
import '../../../../core/entities/subject.dart' as entity;
import '../../../../core/entities/note.dart' as entity;
import '../../../../core/entities/card.dart' as entity;
import '../../domain/repositories/deck_repository.dart';
import 'package:drift/drift.dart';

class DeckRepositoryImpl implements IDeckRepository {
  final AppDatabase _db;

  DeckRepositoryImpl(this._db);

  @override
  Future<List<entity.Deck>> getAllDecks() async {
    final query = _db.select(_db.decks);
    final results = await query.get();
    
    return results.map((row) => entity.Deck(
      id: row.id,
      subjectId: row.subjectId,
      name: row.name,
      description: row.description,
      createdAt: row.createdAt,
    )).toList();
  }

  @override
  Future<List<entity.Deck>> getDecksBySubject(int subjectId) async {
    final query = _db.select(_db.decks)
      ..where((deck) => deck.subjectId.equals(subjectId));
    final results = await query.get();
    
    return results.map((row) => entity.Deck(
      id: row.id,
      subjectId: row.subjectId,
      name: row.name,
      description: row.description,
      createdAt: row.createdAt,
    )).toList();
  }

  @override
  Future<entity.Deck?> getDeckById(int id) async {
    final query = _db.select(_db.decks)
      ..where((deck) => deck.id.equals(id));
    final result = await query.getSingleOrNull();
    
    if (result == null) return null;
    
    return entity.Deck(
      id: result.id,
      subjectId: result.subjectId,
      name: result.name,
      description: result.description,
      createdAt: result.createdAt,
    );
  }

  @override
  Future<int> createDeck(entity.Deck deck) async {
    final companion = DecksCompanion(
      subjectId: Value(deck.subjectId),
      name: Value(deck.name),
      description: Value(deck.description),
      createdAt: Value(deck.createdAt),
    );
    
    return await _db.into(_db.decks).insert(companion);
  }

  @override
  Future<void> updateDeck(entity.Deck deck) async {
    final companion = DecksCompanion(
      id: Value(deck.id!),
      subjectId: Value(deck.subjectId),
      name: Value(deck.name),
      description: Value(deck.description),
      createdAt: Value(deck.createdAt),
    );
    
    await _db.update(_db.decks).replace(companion);
  }

  @override
  Future<void> deleteDeck(int id) async {
    await (_db.delete(_db.decks)..where((deck) => deck.id.equals(id))).go();
  }

  @override
  Future<List<entity.Subject>> getAllSubjects() async {
    final query = _db.select(_db.subjects);
    final results = await query.get();
    
    return results.map((row) => entity.Subject(
      id: row.id,
      name: row.name,
      createdAt: row.createdAt,
    )).toList();
  }

  @override
  Future<int> createSubject(entity.Subject subject) async {
    final companion = SubjectsCompanion(
      name: Value(subject.name),
      createdAt: Value(subject.createdAt),
    );
    
    return await _db.into(_db.subjects).insert(companion);
  }
  
  @override
  Future<int> createBasicNoteType() async {
    // Check if basic note type already exists
    final existing = await (_db.select(_db.noteTypes)
      ..where((nt) => nt.name.equals('Basic'))).getSingleOrNull();
    
    if (existing != null) return existing.id!;
    
    final companion = NoteTypesCompanion(
      name: const Value('Basic'),
      fieldsJson: const Value('["Front", "Back"]'),
    );
    
    return await _db.into(_db.noteTypes).insert(companion);
  }
  
  @override
  Future<int> createBasicCardTemplate(int noteTypeId) async {
    // Check if basic template already exists
    final existing = await (_db.select(_db.cardTemplates)
      ..where((ct) => ct.noteTypeId.equals(noteTypeId) & ct.name.equals('Card 1'))).getSingleOrNull();
    
    if (existing != null) return existing.id!;
    
    final companion = CardTemplatesCompanion(
      noteTypeId: Value(noteTypeId),
      name: const Value('Card 1'),
      frontTemplate: const Value('{{Front}}'),
      backTemplate: const Value('{{Back}}'),
    );
    
    return await _db.into(_db.cardTemplates).insert(companion);
  }
  
  @override
  Future<int> createNote(entity.Note note) async {
    final companion = NotesCompanion(
      noteTypeId: Value(note.noteTypeId),
      guid: Value(note.guid),
      createdAt: Value(note.createdAt),
    );
    
    return await _db.into(_db.notes).insert(companion);
  }
  
  @override
  Future<void> createField(int noteId, String fieldName, String content) async {
    final companion = FieldsCompanion(
      noteId: Value(noteId),
      fieldName: Value(fieldName),
      content: Value(content),
    );
    
    await _db.into(_db.fields).insert(companion);
  }
  
  @override
  Future<int> createCard(entity.Card card) async {
    final companion = CardsCompanion(
      noteId: Value(card.noteId),
      deckId: Value(card.deckId),
      templateId: Value(card.templateId),
      createdAt: Value(card.createdAt),
    );
    
    return await _db.into(_db.cards).insert(companion);
  }
  
  @override
  Future<void> createInitialSchedulingState(int cardId) async {
    final companion = CardSchedulingStatesCompanion(
      cardId: Value(cardId),
      due: Value(DateTime.now()),
      stability: const Value(0.0),
      difficulty: const Value(0.0),
      lapses: const Value(0),
      state: const Value(0), // New card state
    );
    
    await _db.into(_db.cardSchedulingStates).insert(companion);
  }
}