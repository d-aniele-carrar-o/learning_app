import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app.dart';
import 'core/di/providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize core services
  await initializeServices();
  
  runApp(
    ProviderScope(
      child: ScreenUtilInit(
        designSize: const Size(375, 812), // iPhone 13 Pro dimensions
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) => const LearningApp(),
      ),
    ),
  );
}