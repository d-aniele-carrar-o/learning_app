import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../shared/widgets/adaptive_scaffold.dart';
import '../../../../shared/widgets/responsive_layout.dart';
import '../../../../shared/widgets/progress_indicator.dart';
import '../widgets/deck_overview_card.dart';
import '../widgets/study_heatmap.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AdaptiveScaffold(
      appBar: AppBar(
        title: const Text('Learning Dashboard'),
        elevation: 0,
      ),
      navigationItems: const [
        NavigationItem(icon: Icons.dashboard, label: 'Dashboard'),
        NavigationItem(icon: Icons.library_books, label: 'Decks'),
        NavigationItem(icon: Icons.school, label: 'Study'),
        NavigationItem(icon: Icons.analytics, label: 'Analytics'),
        NavigationItem(icon: Icons.settings, label: 'Settings'),
      ],
      selectedIndex: 0,
      onNavigationChanged: (index) {},
      body: ResponsiveLayout(
        mobile: _MobileDashboard(),
        tablet: _TabletDashboard(),
        desktop: _DesktopDashboard(),
      ),
    );
  }
}

class _MobileDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStatsSection(),
          SizedBox(height: 24.h),
          _buildDecksSection(),
          SizedBox(height: 24.h),
          _buildQuickActions(),
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            const XpProgressBar(
              currentXp: 2500,
              xpForNextLevel: 500,
              currentLevel: 3,
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(label: 'Cards Due', value: '23'),
                _StatItem(label: 'New Cards', value: '5'),
                const StreakIndicator(streakCount: 7),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDecksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your Decks',
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 120.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            itemBuilder: (context, index) => Padding(
              padding: EdgeInsets.only(right: 12.w),
              child: const DeckOverviewCard(
                deckName: 'Japanese Vocabulary',
                dueCards: 15,
                newCards: 3,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start Study'),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text('Add Deck'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TabletDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              children: [
                _buildStatsCard(),
                SizedBox(height: 24.h),
                _buildDecksGrid(),
              ],
            ),
          ),
          SizedBox(width: 24.w),
          Expanded(
            child: Column(
              children: [
                _buildHeatmapCard(),
                SizedBox(height: 24.h),
                _buildQuickActionsCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            const XpProgressBar(
              currentXp: 2500,
              xpForNextLevel: 500,
              currentLevel: 3,
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(label: 'Cards Due', value: '23'),
                _StatItem(label: 'New Cards', value: '5'),
                _StatItem(label: 'Learned', value: '145'),
                const StreakIndicator(streakCount: 7),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDecksGrid() {
    return Expanded(
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.5,
        ),
        itemCount: 4,
        itemBuilder: (context, index) => const DeckOverviewCard(
          deckName: 'Japanese Vocabulary',
          dueCards: 15,
          newCards: 3,
        ),
      ),
    );
  }

  Widget _buildHeatmapCard() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Study Activity',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16.h),
            const StudyHeatmap(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionsCard() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Actions',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16.h),
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Start Study Session'),
                  ),
                ),
                SizedBox(height: 12.h),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add),
                    label: const Text('Create New Deck'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopDashboard extends _TabletDashboard {}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
        ),
      ],
    );
  }
}