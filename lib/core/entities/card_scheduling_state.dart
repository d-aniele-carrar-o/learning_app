import '../../../features/04_study_session/domain/entities/card_state.dart';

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