class Note {
  final int? id;
  final int noteTypeId;
  final String guid;
  final DateTime createdAt;

  const Note({
    this.id,
    required this.noteTypeId,
    required this.guid,
    required this.createdAt,
  });

  Note copyWith({
    int? id,
    int? noteTypeId,
    String? guid,
    DateTime? createdAt,
  }) {
    return Note(
      id: id ?? this.id,
      noteTypeId: noteTypeId ?? this.noteTypeId,
      guid: guid ?? this.guid,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}