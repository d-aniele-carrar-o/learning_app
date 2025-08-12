import 'package:drift/drift.dart';
import '../../../../core/db/database.dart';
import '../../../../core/entities/card.dart' as entity;
import '../../domain/entities/card_state.dart' as domain;
import '../../domain/entities/review_log.dart' as entity;
import '../../domain/repositories/study_session_repository.dart';

class StudySessionRepositoryImpl implements IStudySessionRepository {
  final AppDatabase _db;

  StudySessionRepositoryImpl(this._db);

  @override
  Future<List<entity.Card>> getDueCards(int deckId) async {
    final query = _db.select(_db.cards).join([
      leftOuterJoin(
        _db.cardSchedulingStates,
        _db.cardSchedulingStates.cardId.equalsExp(_db.cards.id),
      ),
    ])
      ..where(_db.cards.deckId.equals(deckId))
      ..where(
        _db.cardSchedulingStates.due.isSmallerOrEqualValue(DateTime.now()) |
        _db.cardSchedulingStates.cardId.isNull(), // Include new cards without scheduling state
      );

    final results = await query.get();
    return results.map((row) {
      final card = row.readTable(_db.cards);
      return entity.Card(
        id: card.id,
        noteId: card.noteId,
        deckId: card.deckId,
        templateId: card.templateId,
        createdAt: card.createdAt,
      );
    }).toList();
  }

  @override
  Future<entity.Card?> getNextCard(int deckId) async {
    final dueCards = await getDueCards(deckId);
    return dueCards.isNotEmpty ? dueCards.first : null;
  }

  @override
  Future<domain.CardSchedulingState?> getCardSchedulingState(int cardId) async {
    final query = _db.select(_db.cardSchedulingStates)
      ..where((state) => state.cardId.equals(cardId));
    final result = await query.getSingleOrNull();
    
    if (result == null) return null;
    
    return domain.CardSchedulingState(
      cardId: result.cardId,
      due: result.due,
      stability: result.stability,
      difficulty: result.difficulty,
      lapses: result.lapses,
      state: domain.CardState.fromValue(result.state),
    );
  }

  @override
  Future<void> updateCardSchedulingState(domain.CardSchedulingState state) async {
    final companion = CardSchedulingStatesCompanion(
      cardId: Value(state.cardId),
      due: Value(state.due),
      stability: Value(state.stability),
      difficulty: Value(state.difficulty),
      lapses: Value(state.lapses),
      state: Value(state.state.value),
    );
    
    await _db.into(_db.cardSchedulingStates).insertOnConflictUpdate(companion);
  }

  @override
  Future<void> logReview(entity.ReviewLog reviewLog) async {
    final companion = ReviewLogsCompanion(
      cardId: Value(reviewLog.cardId),
      reviewTime: Value(reviewLog.reviewTime),
      rating: Value(reviewLog.rating),
      durationMs: Value(reviewLog.durationMs),
    );
    
    await _db.into(_db.reviewLogs).insert(companion);
  }

  @override
  Future<Map<String, String>> getCardContent(int cardId) async {
    final query = _db.select(_db.cards).join([
      innerJoin(_db.notes, _db.notes.id.equalsExp(_db.cards.noteId)),
      innerJoin(_db.fields, _db.fields.noteId.equalsExp(_db.notes.id)),
      innerJoin(_db.cardTemplates, _db.cardTemplates.id.equalsExp(_db.cards.templateId)),
    ])
      ..where(_db.cards.id.equals(cardId));

    final results = await query.get();
    final content = <String, String>{};
    
    for (final row in results) {
      final field = row.readTable(_db.fields);
      content[field.fieldName] = field.content;
    }
    
    // Add template information
    if (results.isNotEmpty) {
      final template = results.first.readTable(_db.cardTemplates);
      content['frontTemplate'] = template.frontTemplate;
      content['backTemplate'] = template.backTemplate;
    }
    
    return content;
  }

  @override
  Future<int> getDueCardCount(int deckId) async {
    final query = _db.selectOnly(_db.cards).join([
      leftOuterJoin(
        _db.cardSchedulingStates,
        _db.cardSchedulingStates.cardId.equalsExp(_db.cards.id),
      ),
    ])
      ..addColumns([_db.cards.id.count()])
      ..where(_db.cards.deckId.equals(deckId))
      ..where(_db.cardSchedulingStates.due.isSmallerOrEqualValue(DateTime.now()));

    final result = await query.getSingle();
    return result.read(_db.cards.id.count()) ?? 0;
  }

  @override
  Future<int> getNewCardCount(int deckId) async {
    final query = _db.selectOnly(_db.cards).join([
      leftOuterJoin(
        _db.cardSchedulingStates,
        _db.cardSchedulingStates.cardId.equalsExp(_db.cards.id),
      ),
    ])
      ..addColumns([_db.cards.id.count()])
      ..where(_db.cards.deckId.equals(deckId))
      ..where(_db.cardSchedulingStates.state.equals(domain.CardState.newCard.value));

    final result = await query.getSingle();
    return result.read(_db.cards.id.count()) ?? 0;
  }
}