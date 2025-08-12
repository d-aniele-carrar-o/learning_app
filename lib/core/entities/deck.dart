class Deck {
  final int? id;
  final int subjectId;
  final String name;
  final String? description;
  final DateTime createdAt;

  const Deck({
    this.id,
    required this.subjectId,
    required this.name,
    this.description,
    required this.createdAt,
  });

  Deck copyWith({
    int? id,
    int? subjectId,
    String? name,
    String? description,
    DateTime? createdAt,
  }) {
    return Deck(
      id: id ?? this.id,
      subjectId: subjectId ?? this.subjectId,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}