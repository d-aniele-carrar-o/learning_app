import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/app_providers.dart';
import '../../../../shared/widgets/adaptive_scaffold.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AdaptiveScaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
      ),
      navigationItems: const [
        NavigationItem(icon: Icons.dashboard, label: 'Dashboard'),
        NavigationItem(icon: Icons.library_books, label: 'Decks'),
        NavigationItem(icon: Icons.school, label: 'Study'),
        NavigationItem(icon: Icons.analytics, label: 'Analytics'),
        NavigationItem(icon: Icons.settings, label: 'Settings'),
      ],
      selectedIndex: 4,
      onNavigationChanged: (index) {},
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          _buildStudySection(context, ref),
          SizedBox(height: 24.h),
          _buildGamificationSection(context, ref),
          SizedBox(height: 24.h),
          _buildNotificationSection(context, ref),
          SizedBox(height: 24.h),
          _buildDataSection(context, ref),
        ],
      ),
    );
  }

  Widget _buildStudySection(BuildContext context, WidgetRef ref) {
    final desiredRetention = ref.watch(desiredRetentionProvider);
    final dailyGoal = ref.watch(dailyStudyGoalProvider);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Study Settings',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            ListTile(
              title: const Text('Desired Retention Rate'),
              subtitle: Text('${(desiredRetention * 100).toInt()}%'),
              trailing: SizedBox(
                width: 200.w,
                child: Slider(
                  value: desiredRetention,
                  min: 0.7,
                  max: 0.98,
                  divisions: 28,
                  onChanged: (value) {
                    ref.read(desiredRetentionProvider.notifier).state = value;
                  },
                ),
              ),
            ),
            ListTile(
              title: const Text('Daily Study Goal'),
              subtitle: Text('$dailyGoal cards per day'),
              trailing: SizedBox(
                width: 200.w,
                child: Slider(
                  value: dailyGoal.toDouble(),
                  min: 5,
                  max: 100,
                  divisions: 19,
                  onChanged: (value) {
                    ref.read(dailyStudyGoalProvider.notifier).state = value.toInt();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGamificationSection(BuildContext context, WidgetRef ref) {
    final enableGamification = ref.watch(enableGamificationProvider);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Gamification',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            SwitchListTile(
              title: const Text('Enable Gamification'),
              subtitle: const Text('Show XP, streaks, and badges'),
              value: enableGamification,
              onChanged: (value) {
                ref.read(enableGamificationProvider.notifier).state = value;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationSection(BuildContext context, WidgetRef ref) {
    final reminderTime = ref.watch(studyReminderTimeProvider);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notifications',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            ListTile(
              title: const Text('Study Reminder'),
              subtitle: Text(
                reminderTime != null 
                    ? 'Daily at ${TimeOfDay.fromDateTime(reminderTime).format(context)}'
                    : 'Not set',
              ),
              trailing: TextButton(
                onPressed: () => _selectReminderTime(context, ref),
                child: const Text('Set Time'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataSection(BuildContext context, WidgetRef ref) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Data Management',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            ListTile(
              title: const Text('Export Data'),
              subtitle: const Text('Export your decks and progress'),
              trailing: const Icon(Icons.download),
              onTap: () => _exportData(context),
            ),
            ListTile(
              title: const Text('Import Anki Deck'),
              subtitle: const Text('Import .apkg files'),
              trailing: const Icon(Icons.upload),
              onTap: () => _importAnkiDeck(context, ref),
            ),
            ListTile(
              title: const Text('Reset Progress'),
              subtitle: const Text('Clear all study progress'),
              trailing: const Icon(Icons.warning, color: Colors.red),
              onTap: () => _resetProgress(context),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectReminderTime(BuildContext context, WidgetRef ref) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    
    if (time != null) {
      final now = DateTime.now();
      final reminderTime = DateTime(
        now.year,
        now.month,
        now.day,
        time.hour,
        time.minute,
      );
      ref.read(studyReminderTimeProvider.notifier).state = reminderTime;
    }
  }

  void _exportData(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Export functionality coming soon')),
    );
  }

  void _importAnkiDeck(BuildContext context, WidgetRef ref) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Import functionality available in Deck Management')),
    );
  }

  void _resetProgress(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Progress'),
        content: const Text(
          'This will permanently delete all your study progress. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Progress reset functionality coming soon')),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}