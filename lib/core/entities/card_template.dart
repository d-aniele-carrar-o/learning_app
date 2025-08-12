class CardTemplate {
  final int? id;
  final int noteTypeId;
  final String name;
  final String frontTemplate;
  final String backTemplate;

  const CardTemplate({
    this.id,
    required this.noteTypeId,
    required this.name,
    required this.frontTemplate,
    required this.backTemplate,
  });

  CardTemplate copyWith({
    int? id,
    int? noteTypeId,
    String? name,
    String? frontTemplate,
    String? backTemplate,
  }) {
    return CardTemplate(
      id: id ?? this.id,
      noteTypeId: noteTypeId ?? this.noteTypeId,
      name: name ?? this.name,
      frontTemplate: frontTemplate ?? this.frontTemplate,
      backTemplate: backTemplate ?? this.backTemplate,
    );
  }
}