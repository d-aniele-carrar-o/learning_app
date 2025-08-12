class Field {
  final int? id;
  final int noteId;
  final String fieldName;
  final String content;

  const Field({
    this.id,
    required this.noteId,
    required this.fieldName,
    required this.content,
  });

  Field copyWith({
    int? id,
    int? noteId,
    String? fieldName,
    String? content,
  }) {
    return Field(
      id: id ?? this.id,
      noteId: noteId ?? this.noteId,
      fieldName: fieldName ?? this.fieldName,
      content: content ?? this.content,
    );
  }
}