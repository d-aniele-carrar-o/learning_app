import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudyHeatmap extends StatelessWidget {
  const StudyHeatmap({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWeekLabels(),
          SizedBox(height: 8.h),
          Expanded(child: _buildHeatmapGrid()),
          SizedBox(height: 8.h),
          _buildLegend(),
        ],
      ),
    );
  }

  Widget _buildWeekLabels() {
    const days = ['Mon', 'Wed', 'Fri'];
    return Row(
      children: [
        SizedBox(width: 20.w),
        ...days.map((day) => Expanded(
          child: Text(
            day,
            style: TextStyle(fontSize: 10.sp, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        )),
      ],
    );
  }

  Widget _buildHeatmapGrid() {
    return Row(
      children: [
        _buildMonthLabels(),
        SizedBox(width: 8.w),
        Expanded(child: _buildGrid()),
      ],
    );
  }

  Widget _buildMonthLabels() {
    return SizedBox(
      width: 12.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: ['Dec', 'Jan', 'Feb']
            .map((month) => Text(
                  month,
                  style: TextStyle(fontSize: 8.sp, color: Colors.grey[600]),
                ))
            .toList(),
      ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        crossAxisSpacing: 2.w,
        mainAxisSpacing: 2.h,
      ),
      itemCount: 91, // ~13 weeks
      itemBuilder: (context, index) {
        final intensity = _getIntensity(index);
        return Container(
          decoration: BoxDecoration(
            color: _getColorForIntensity(intensity),
            borderRadius: BorderRadius.circular(2.r),
          ),
        );
      },
    );
  }

  Widget _buildLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text('Less', style: TextStyle(fontSize: 10.sp, color: Colors.grey[600])),
        SizedBox(width: 4.w),
        ...List.generate(5, (index) => Container(
          width: 8.w,
          height: 8.h,
          margin: EdgeInsets.only(right: 2.w),
          decoration: BoxDecoration(
            color: _getColorForIntensity(index),
            borderRadius: BorderRadius.circular(1.r),
          ),
        )),
        SizedBox(width: 4.w),
        Text('More', style: TextStyle(fontSize: 10.sp, color: Colors.grey[600])),
      ],
    );
  }

  int _getIntensity(int index) {
    // Mock data - in real app, this would come from actual study data
    final random = (index * 17) % 100;
    if (random < 20) return 0;
    if (random < 40) return 1;
    if (random < 60) return 2;
    if (random < 80) return 3;
    return 4;
  }

  Color _getColorForIntensity(int intensity) {
    const colors = [
      Color(0xFFEBEDF0),
      Color(0xFFC6E48B),
      Color(0xFF7BC96F),
      Color(0xFF239A3B),
      Color(0xFF196127),
    ];
    return colors[intensity.clamp(0, 4)];
  }
}