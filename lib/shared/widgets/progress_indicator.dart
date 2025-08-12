import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class XpProgressBar extends StatelessWidget {
  final int currentXp;
  final int xpForNextLevel;
  final int currentLevel;

  const XpProgressBar({
    super.key,
    required this.currentXp,
    required this.xpForNextLevel,
    required this.currentLevel,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (currentXp % 1000) / 1000.0;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Level $currentLevel',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '$xpForNextLevel XP to next level',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        SizedBox(height: 8.h),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(
            Theme.of(context).primaryColor,
          ),
        ),
      ],
    );
  }
}

class StreakIndicator extends StatelessWidget {
  final int streakCount;
  final bool isActive;

  const StreakIndicator({
    super.key,
    required this.streakCount,
    this.isActive = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isActive ? Colors.orange[100] : Colors.grey[200],
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isActive ? Colors.orange : Colors.grey,
          width: 2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.local_fire_department,
            color: isActive ? Colors.orange : Colors.grey,
            size: 20.sp,
          ),
          SizedBox(width: 4.w),
          Text(
            '$streakCount',
            style: TextStyle(
              color: isActive ? Colors.orange[800] : Colors.grey[600],
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
            ),
          ),
        ],
      ),
    );
  }
}