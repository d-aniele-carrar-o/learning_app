class Card {
  final int? id;
  final int noteId;
  final int deckId;
  final int templateId;
  final DateTime createdAt;

  const Card({
    this.id,
    required this.noteId,
    required this.deckId,
    required this.templateId,
    required this.createdAt,
  });

  Card copyWith({
    int? id,
    int? noteId,
    int? deckId,
    int? templateId,
    DateTime? createdAt,
  }) {
    return Card(
      id: id ?? this.id,
      noteId: noteId ?? this.noteId,
      deckId: deckId ?? this.deckId,
      templateId: templateId ?? this.templateId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}