import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../providers/deck_providers.dart';
import '../widgets/deck_card.dart';
import '../../../../core/utils/extensions.dart';

class DeckListScreen extends ConsumerWidget {
  const DeckListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final decksAsync = ref.watch(decksProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Decks'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddDeckOptions(context),
          ),
        ],
      ),
      body: decksAsync.when(
        data: (decks) => decks.isEmpty
            ? _buildEmptyState(context)
            : _buildDeckList(context, ref, decks),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64.w,
                color: context.colorScheme.error,
              ),
              SizedBox(height: 16.h),
              Text(
                'Error loading decks',
                style: context.textTheme.titleMedium,
              ),
              SizedBox(height: 8.h),
              Text(
                error.toString(),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              ElevatedButton(
                onPressed: () => ref.invalidate(decksProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddDeckOptions(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Deck'),
      ),
    );
  }

  Widget _buildDeckList(BuildContext context, WidgetRef ref, List decks) {
    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: decks.length,
      itemBuilder: (context, index) {
        final deck = decks[index];
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: DeckCard(
            deck: deck,
            newCards: 5, // TODO: Get actual counts
            dueCards: 3,
            onTap: () => context.go('/study/${deck.id}'),
            onDelete: () => _deleteDeck(context, ref, deck.id!),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.library_books_outlined,
              size: 80.w,
              color: context.colorScheme.outline,
            ),
            SizedBox(height: 24.h),
            Text(
              'No decks yet',
              style: context.textTheme.headlineSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'Create your first deck or import from Anki to start learning',
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),
            ElevatedButton.icon(
              onPressed: () => _showAddDeckOptions(context),
              icon: const Icon(Icons.add),
              label: const Text('Add Your First Deck'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _deleteDeck(BuildContext context, WidgetRef ref, int deckId) async {
    try {
      final deleteUseCase = ref.read(deleteDeckUseCaseProvider);
      await deleteUseCase(deckId);
      ref.invalidate(decksProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Deck deleted successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error deleting deck: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showAddDeckOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.create),
              title: const Text('Create New Deck'),
              subtitle: const Text('Build your own flashcards'),
              onTap: () {
                Navigator.pop(context);
                context.go('/create-deck');
              },
            ),
            ListTile(
              leading: const Icon(Icons.file_upload),
              title: const Text('Import from Anki'),
              subtitle: const Text('Import .apkg files'),
              onTap: () {
                Navigator.pop(context);
                context.go('/import-deck');
              },
            ),
          ],
        ),
      ),
    );
  }
}