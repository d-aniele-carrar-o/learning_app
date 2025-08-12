class Subject {
  final int? id;
  final String name;
  final DateTime createdAt;

  const Subject({
    this.id,
    required this.name,
    required this.createdAt,
  });

  Subject copyWith({
    int? id,
    String? name,
    DateTime? createdAt,
  }) {
    return Subject(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}