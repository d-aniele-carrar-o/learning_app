import 'dart:math' as math;
import '../entities/card_state.dart';

abstract class IFSRSService {
  /// Calculate next review parameters based on current state and user rating
  CardSchedulingState calculateNextState({
    required CardSchedulingState currentState,
    required int rating,
    required DateTime reviewTime,
  });

  /// Get the next review interval in days based on stability and desired retention
  int getNextInterval({
    required double stability,
    double desiredRetention = 0.9,
  });

  /// Initialize a new card with default FSRS parameters
  CardSchedulingState initializeNewCard(int cardId);
  
  /// Create initial scheduling state for a new card
  CardSchedulingState createInitialState(int cardId);
}

class FSRSService implements IFSRSService {
  // FSRS default parameters - these would be optimized based on user data
  static const List<double> _defaultWeights = [
    0.4, 0.6, 2.4, 5.8, 4.93, 0.94, 0.86, 0.01, 1.49, 0.14, 0.94, 2.18, 0.05, 0.34, 1.26, 0.29, 2.61
  ];
  
  final double _desiredRetention;
  
  const FSRSService({double desiredRetention = 0.9}) : _desiredRetention = desiredRetention;

  @override
  CardSchedulingState calculateNextState({
    required CardSchedulingState currentState,
    required int rating,
    required DateTime reviewTime,
  }) {
    // Simplified FSRS implementation
    // In production, use the actual FSRS package
    
    double newDifficulty = _calculateDifficulty(currentState.difficulty, rating);
    double newStability = _calculateStability(
      currentState.stability,
      currentState.difficulty,
      rating,
      currentState.state,
    );
    
    CardState newState = _getNextState(currentState.state, rating);
    int newLapses = rating == 1 ? currentState.lapses + 1 : currentState.lapses;
    
    DateTime newDue = reviewTime.add(
      Duration(days: getNextInterval(
        stability: newStability,
        desiredRetention: _desiredRetention,
      )),
    );

    return CardSchedulingState(
      cardId: currentState.cardId,
      due: newDue,
      stability: newStability,
      difficulty: newDifficulty,
      lapses: newLapses,
      state: newState,
    );
  }

  @override
  int getNextInterval({
    required double stability,
    double desiredRetention = 0.9,
  }) {
    // Simplified interval calculation
    // I = S * (R^(1/c) - 1) where c is a constant
    const double c = 0.2;
    double interval = stability * (desiredRetention.pow(1/c) - 1);
    return interval.round().clamp(1, 36500); // Max 100 years
  }

  @override
  CardSchedulingState initializeNewCard(int cardId) {
    return CardSchedulingState(
      cardId: cardId,
      due: DateTime.now(),
      stability: 1.0,
      difficulty: 5.0,
      lapses: 0,
      state: CardState.newCard,
    );
  }
  
  @override
  CardSchedulingState createInitialState(int cardId) {
    return initializeNewCard(cardId);
  }

  double _calculateDifficulty(double currentDifficulty, int rating) {
    // Simplified difficulty calculation
    double change = (rating - 3) * -0.2;
    return (currentDifficulty + change).clamp(1.0, 10.0);
  }

  double _calculateStability(
    double currentStability,
    double difficulty,
    int rating,
    CardState state,
  ) {
    // Simplified stability calculation
    if (rating == 1) {
      return currentStability * 0.5; // Reduce stability on failure
    } else {
      double multiplier = 1.0 + (rating - 2) * 0.3;
      return currentStability * multiplier;
    }
  }

  CardState _getNextState(CardState currentState, int rating) {
    if (rating == 1) {
      return currentState == CardState.newCard 
          ? CardState.learning 
          : CardState.relearning;
    } else {
      return CardState.review;
    }
  }
}

extension on double {
  double pow(double exponent) {
    return math.pow(this, exponent).toDouble();
  }
}