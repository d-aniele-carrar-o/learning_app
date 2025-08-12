import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ClozeCard extends StatelessWidget {
  final String text;
  final String? extra;
  final bool showAnswer;
  final VoidCallback? onTap;

  const ClozeCard({
    super.key,
    required this.text,
    this.extra,
    required this.showAnswer,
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
            _buildClozeText(context),
            if (showAnswer && extra != null && extra!.isNotEmpty) ...[
              SizedBox(height: 16.h),
              Divider(color: Colors.grey[300]),
              SizedBox(height: 16.h),
              Text(
                extra!,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildClozeText(BuildContext context) {
    final parts = _parseClozeText(text);
    
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w500,
        ),
        children: parts.map((part) {
          if (part.isCloze) {
            return TextSpan(
              text: showAnswer ? part.text : '[...]',
              style: TextStyle(
                backgroundColor: showAnswer 
                    ? Colors.yellow.withOpacity(0.3)
                    : Colors.blue.withOpacity(0.2),
                fontWeight: FontWeight.bold,
              ),
            );
          } else {
            return TextSpan(text: part.text);
          }
        }).toList(),
      ),
    );
  }

  List<ClozePart> _parseClozeText(String text) {
    final parts = <ClozePart>[];
    final regex = RegExp(r'\{\{c\d+::(.+?)(?:::(.+?))?\}\}');
    int lastEnd = 0;

    for (final match in regex.allMatches(text)) {
      if (match.start > lastEnd) {
        parts.add(ClozePart(
          text: text.substring(lastEnd, match.start),
          isCloze: false,
        ));
      }
      
      parts.add(ClozePart(
        text: match.group(1)!,
        isCloze: true,
        hint: match.group(2),
      ));
      
      lastEnd = match.end;
    }

    if (lastEnd < text.length) {
      parts.add(ClozePart(
        text: text.substring(lastEnd),
        isCloze: false,
      ));
    }

    return parts;
  }
}

class ClozePart {
  final String text;
  final bool isCloze;
  final String? hint;

  ClozePart({
    required this.text,
    required this.isCloze,
    this.hint,
  });
}