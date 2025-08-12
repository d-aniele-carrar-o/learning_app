class NoteType {
  final int? id;
  final String name;
  final List<String> fields;

  const NoteType({
    this.id,
    required this.name,
    required this.fields,
  });

  NoteType copyWith({
    int? id,
    String? name,
    List<String>? fields,
  }) {
    return NoteType(
      id: id ?? this.id,
      name: name ?? this.name,
      fields: fields ?? this.fields,
    );
  }
}