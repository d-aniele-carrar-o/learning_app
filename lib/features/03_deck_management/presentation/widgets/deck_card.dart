import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/entities/deck.dart';
import '../../../../core/utils/extensions.dart';

class DeckCard extends StatelessWidget {
  final Deck deck;
  final int newCards;
  final int dueCards;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const DeckCard({
    super.key,
    required this.deck,
    required this.newCards,
    required this.dueCards,
    required this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        onLongPress: onDelete != null ? () => _showDeleteDialog(context) : null,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: context.colorScheme.primaryContainer,
                    child: Icon(
                      _getSubjectIcon(),
                      color: context.colorScheme.onPrimaryContainer,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          deck.name,
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (deck.description != null) ...[
                          SizedBox(height: 4.h),
                          Text(
                            deck.description!,
                            style: context.textTheme.bodySmall?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (onDelete != null)
                    PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'delete') {
                          _showDeleteDialog(context);
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete, color: Colors.red),
                              SizedBox(width: 8),
                              Text('Delete'),
                            ],
                          ),
                        ),
                      ],
                    )
                  else
                    Icon(
                      Icons.chevron_right,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  _buildStatChip(
                    context,
                    'New',
                    newCards,
                    context.colorScheme.primary,
                  ),
                  SizedBox(width: 8.w),
                  _buildStatChip(
                    context,
                    'Due',
                    dueCards,
                    dueCards > 0 ? context.colorScheme.error : context.colorScheme.outline,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatChip(BuildContext context, String label, int count, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        '$count $label',
        style: context.textTheme.bodySmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Deck'),
        content: Text('Are you sure you want to delete "${deck.name}"? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onDelete?.call();
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  IconData _getSubjectIcon() {
    // Simple icon mapping based on deck name
    final name = deck.name.toLowerCase();
    if (name.contains('japanese') || name.contains('language')) {
      return Icons.translate;
    } else if (name.contains('math') || name.contains('science')) {
      return Icons.calculate;
    } else if (name.contains('history')) {
      return Icons.history_edu;
    } else if (name.contains('medical') || name.contains('anatomy')) {
      return Icons.medical_services;
    }
    return Icons.school;
  }
}