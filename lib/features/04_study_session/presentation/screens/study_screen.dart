import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../providers/study_session_providers.dart';
import '../widgets/flashcard_widget.dart';
import '../widgets/rating_buttons.dart';
import '../../../../core/utils/extensions.dart';

class StudyScreen extends ConsumerStatefulWidget {
  final int deckId;
  
  const StudyScreen({super.key, required this.deckId});

  @override
  ConsumerState<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends ConsumerState<StudyScreen> {
  DateTime? _cardStartTime;
  bool _isSubmittingReview = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadNextCard();
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentCard = ref.watch(currentCardProvider);
    final showAnswer = ref.watch(showAnswerProvider);
    final stats = ref.watch(sessionStatsProvider);

    if (currentCard == null) {
      return _buildLoadingOrComplete(context);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Study Session'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => _showSessionStats(context, stats),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: stats.progress,
              backgroundColor: context.colorScheme.surfaceVariant,
            ),
            SizedBox(height: 8.h),
            Text(
              '${stats.currentIndex + 1} of ${stats.totalCards} cards',
              style: context.textTheme.bodySmall,
            ),
            SizedBox(height: 24.h),
            
            // Flashcard
            Expanded(
              child: FutureBuilder<Map<String, String>>(
                future: _getCardContent(currentCard.id!),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return FlashcardWidget(
                      content: snapshot.data!,
                      showAnswer: showAnswer,
                      onTap: showAnswer ? () {} : _showAnswer,
                    );
                  }
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
            
            SizedBox(height: 24.h),
            
            // Action buttons
            if (!showAnswer)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _showAnswer,
                  child: const Text('Show Answer'),
                ),
              )
            else
              RatingButtons(
                onRating: _handleRating,
                enabled: !_isSubmittingReview,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingOrComplete(BuildContext context) {
    final stats = ref.watch(sessionStatsProvider);
    
    if (stats.totalReviews == 0) {
      return Scaffold(
        appBar: AppBar(title: const Text('Study Session')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    
    return Scaffold(
      appBar: AppBar(title: const Text('Session Complete')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(32.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.celebration,
                size: 80.w,
                color: context.colorScheme.primary,
              ),
              SizedBox(height: 24.h),
              Text(
                'Great job!',
                style: context.textTheme.headlineMedium,
              ),
              SizedBox(height: 16.h),
              Text(
                'You reviewed ${stats.totalReviews} cards',
                style: context.textTheme.bodyLarge,
              ),
              Text(
                'Accuracy: ${(stats.accuracy * 100).toStringAsFixed(1)}%',
                style: context.textTheme.bodyLarge,
              ),
              SizedBox(height: 32.h),
              ElevatedButton(
                onPressed: () => context.go('/decks'),
                child: const Text('Back to Decks'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _loadNextCard() async {
    try {
      final useCase = ref.read(getNextCardUseCaseProvider);
      final nextCard = await useCase(widget.deckId);
      
      ref.read(currentCardProvider.notifier).state = nextCard;
      ref.read(showAnswerProvider.notifier).state = false;
      _cardStartTime = DateTime.now();
      
      if (nextCard != null) {
        final stats = ref.read(sessionStatsProvider);
        ref.read(sessionStatsProvider.notifier).state = stats.copyWith(
          totalCards: stats.totalCards == 0 ? 10 : stats.totalCards,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading card: $e')),
        );
      }
    }
  }

  Future<Map<String, String>> _getCardContent(int cardId) async {
    final repository = ref.read(studySessionRepositoryProvider);
    return await repository.getCardContent(cardId);
  }

  void _showAnswer() {
    ref.read(showAnswerProvider.notifier).state = true;
  }

  Future<void> _handleRating(int rating) async {
    final currentCard = ref.read(currentCardProvider);
    if (currentCard == null || _cardStartTime == null) return;

    setState(() => _isSubmittingReview = true);

    try {
      final duration = DateTime.now().difference(_cardStartTime!).inMilliseconds;
      final useCase = ref.read(submitReviewUseCaseProvider);
      
      await useCase(
        cardId: currentCard.id!,
        rating: rating,
        durationMs: duration,
      );

      final stats = ref.read(sessionStatsProvider);
      ref.read(sessionStatsProvider.notifier).state = stats.copyWith(
        currentIndex: stats.currentIndex + 1,
        correctAnswers: rating >= 3 ? stats.correctAnswers + 1 : stats.correctAnswers,
        totalReviews: stats.totalReviews + 1,
      );

      await _loadNextCard();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error submitting review: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmittingReview = false);
    }
  }

  void _showSessionStats(BuildContext context, StudySessionStats stats) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Session Stats'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Cards reviewed: ${stats.totalReviews}'),
            Text('Accuracy: ${(stats.accuracy * 100).toStringAsFixed(1)}%'),
            Text('Progress: ${(stats.progress * 100).toStringAsFixed(1)}%'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}