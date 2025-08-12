import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../widgets/feature_card.dart';
import '../../../02_authentication/presentation/providers/auth_providers.dart';
import '../../../../core/utils/extensions.dart';

class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              SizedBox(height: 40.h),
              Icon(
                Icons.psychology,
                size: 100.w,
                color: context.colorScheme.primary,
              ),
              SizedBox(height: 24.h),
              Text(
                'Learning App',
                style: context.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.colorScheme.primary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              Text(
                'Master any subject with intelligent spaced repetition',
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40.h),
              
              // Feature cards
              if (context.isDesktop)
                _buildDesktopFeatures(context)
              else
                _buildMobileFeatures(context),
              
              SizedBox(height: 40.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _getStarted(context, ref),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                  ),
                  child: const Text('Get Started'),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Free • No account required',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileFeatures(BuildContext context) {
    return Column(
      children: [
        FeatureCard(
          icon: Icons.psychology,
          title: 'FSRS Algorithm',
          description: 'Advanced spaced repetition that adapts to your memory',
          color: context.colorScheme.primary,
        ),
        SizedBox(height: 16.h),
        FeatureCard(
          icon: Icons.translate,
          title: 'Any Subject',
          description: 'Learn languages, medicine, history, or anything else',
          color: context.colorScheme.secondary,
        ),
        SizedBox(height: 16.h),
        FeatureCard(
          icon: Icons.file_upload,
          title: 'Anki Import',
          description: 'Import your existing Anki decks seamlessly',
          color: context.colorScheme.tertiary,
        ),
      ],
    );
  }

  Widget _buildDesktopFeatures(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FeatureCard(
            icon: Icons.psychology,
            title: 'FSRS Algorithm',
            description: 'Advanced spaced repetition that adapts to your memory',
            color: context.colorScheme.primary,
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: FeatureCard(
            icon: Icons.translate,
            title: 'Any Subject',
            description: 'Learn languages, medicine, history, or anything else',
            color: context.colorScheme.secondary,
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: FeatureCard(
            icon: Icons.file_upload,
            title: 'Anki Import',
            description: 'Import your existing Anki decks seamlessly',
            color: context.colorScheme.tertiary,
          ),
        ),
      ],
    );
  }

  Future<void> _getStarted(BuildContext context, WidgetRef ref) async {
    try {
      final signInUseCase = ref.read(signInUseCaseProvider);
      await signInUseCase();
      
      if (context.mounted) {
        context.go('/decks');
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error getting started: $e')),
        );
      }
    }
  }
}