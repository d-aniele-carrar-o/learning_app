import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/extensions.dart';

class RatingButtons extends StatelessWidget {
  final Function(int) onRating;
  final bool enabled;

  const RatingButtons({
    super.key,
    required this.onRating,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return _buildMobileLayout(context);
    } else {
      return _buildDesktopLayout(context);
    }
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildRatingButton(
                context,
                rating: 1,
                label: 'Again',
                color: context.colorScheme.error,
                onColor: context.colorScheme.onError,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: _buildRatingButton(
                context,
                rating: 2,
                label: 'Hard',
                color: context.colorScheme.tertiary,
                onColor: context.colorScheme.onTertiary,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Expanded(
              child: _buildRatingButton(
                context,
                rating: 3,
                label: 'Good',
                color: context.colorScheme.primary,
                onColor: context.colorScheme.onPrimary,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: _buildRatingButton(
                context,
                rating: 4,
                label: 'Easy',
                color: context.colorScheme.secondary,
                onColor: context.colorScheme.onSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildRatingButton(
            context,
            rating: 1,
            label: 'Again',
            color: context.colorScheme.error,
            onColor: context.colorScheme.onError,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _buildRatingButton(
            context,
            rating: 2,
            label: 'Hard',
            color: context.colorScheme.tertiary,
            onColor: context.colorScheme.onTertiary,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _buildRatingButton(
            context,
            rating: 3,
            label: 'Good',
            color: context.colorScheme.primary,
            onColor: context.colorScheme.onPrimary,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _buildRatingButton(
            context,
            rating: 4,
            label: 'Easy',
            color: context.colorScheme.secondary,
            onColor: context.colorScheme.onSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildRatingButton(
    BuildContext context, {
    required int rating,
    required String label,
    required Color color,
    required Color onColor,
  }) {
    return ElevatedButton(
      onPressed: enabled ? () => onRating(rating) : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: onColor,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: context.textTheme.titleSmall?.copyWith(
              color: onColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (context.isDesktop) ...[
            SizedBox(height: 4.h),
            Text(
              _getRatingDescription(rating),
              style: context.textTheme.bodySmall?.copyWith(
                color: onColor.withOpacity(0.8),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  String _getRatingDescription(int rating) {
    switch (rating) {
      case 1:
        return 'Incorrect response';
      case 2:
        return 'Correct with difficulty';
      case 3:
        return 'Correct with effort';
      case 4:
        return 'Perfect recall';
      default:
        return '';
    }
  }
}