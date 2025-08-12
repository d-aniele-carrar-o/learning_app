class ReviewLog {
  final int? id;
  final int cardId;
  final DateTime reviewTime;
  final int rating; // 1=Again, 2=Hard, 3=Good, 4=Easy
  final int durationMs;

  const ReviewLog({
    this.id,
    required this.cardId,
    required this.reviewTime,
    required this.rating,
    required this.durationMs,
  });

  ReviewLog copyWith({
    int? id,
    int? cardId,
    DateTime? reviewTime,
    int? rating,
    int? durationMs,
  }) {
    return ReviewLog(
      id: id ?? this.id,
      cardId: cardId ?? this.cardId,
      reviewTime: reviewTime ?? this.reviewTime,
      rating: rating ?? this.rating,
      durationMs: durationMs ?? this.durationMs,
    );
  }
}