import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BasicCard extends StatelessWidget {
  final String frontContent;
  final String backContent;
  final bool showBack;
  final VoidCallback? onTap;

  const BasicCard({
    super.key,
    required this.frontContent,
    required this.backContent,
    required this.showBack,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(minHeight: 200.h),
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildContent(context, frontContent),
            if (showBack) ...[
              Divider(
                height: 32.h,
                thickness: 1,
                color: Colors.grey[300],
              ),
              _buildContent(context, backContent),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, String content) {
    return Text(
      content,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w500,
      ),
      textAlign: TextAlign.center,
    );
  }
}