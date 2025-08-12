import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/extensions.dart';

class FlashcardWidget extends StatelessWidget {
  final Map<String, String> content;
  final bool showAnswer;
  final VoidCallback onTap;

  const FlashcardWidget({
    super.key,
    required this.content,
    required this.showAnswer,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(
            minHeight: 200.h,
            maxHeight: context.isMobile ? 400.h : 500.h,
          ),
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Front content
              Expanded(
                child: Center(
                  child: _buildContent(context, _getFrontContent()),
                ),
              ),
              
              // Divider when showing answer
              if (showAnswer) ...[
                SizedBox(height: 16.h),
                Divider(
                  color: context.colorScheme.outline.withOpacity(0.5),
                  thickness: 1,
                ),
                SizedBox(height: 16.h),
                
                // Back content
                Expanded(
                  child: Center(
                    child: _buildContent(context, _getBackContent()),
                  ),
                ),
              ],
              
              // Tap hint
              if (!showAnswer) ...[
                SizedBox(height: 16.h),
                Text(
                  'Tap to reveal answer',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, String text) {
    return SingleChildScrollView(
      child: Text(
        text,
        style: context.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  String _getFrontContent() {
    final template = content['frontTemplate'] ?? '{{Front}}';
    return _renderTemplate(template);
  }

  String _getBackContent() {
    final template = content['backTemplate'] ?? '{{Back}}';
    return _renderTemplate(template);
  }

  String _renderTemplate(String template) {
    String result = template;
    
    // Replace field placeholders with actual field content
    content.forEach((key, value) {
      if (key != 'frontTemplate' && key != 'backTemplate') {
        result = result.replaceAll('{{$key}}', value);
      }
    });
    
    // Clean up any remaining placeholders
    result = result.replaceAll(RegExp(r'\{\{.*?\}\}'), '[Missing Field]');
    
    return result.isEmpty ? '[No Content]' : result;
  }
}