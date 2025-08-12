enum CardState {
  newCard(0),
  learning(1),
  review(2),
  relearning(3);

  const CardState(this.value);
  final int value;

  static CardState fromValue(int value) {
    return CardState.values.firstWhere((state) => state.value == value);
  }
}

class CardSchedulingState {
  final int cardId;
  final DateTime due;
  final double stability;
  final double difficulty;
  final int lapses;
  final CardState state;

  const CardSchedulingState({
    required this.cardId,
    required this.due,
    required this.stability,
    required this.difficulty,
    required this.lapses,
    required this.state,
  });

  CardSchedulingState copyWith({
    int? cardId,
    DateTime? due,
    double? stability,
    double? difficulty,
    int? lapses,
    CardState? state,
  }) {
    return CardSchedulingState(
      cardId: cardId ?? this.cardId,
      due: due ?? this.due,
      stability: stability ?? this.stability,
      difficulty: difficulty ?? this.difficulty,
      lapses: lapses ?? this.lapses,
      state: state ?? this.state,
    );
  }
}