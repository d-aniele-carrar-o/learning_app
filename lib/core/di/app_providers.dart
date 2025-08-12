import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../db/database.dart';
import '../services/template_service.dart';
import '../../features/04_study_session/domain/services/fsrs_service.dart';
import '../../features/05_gamification/domain/services/gamification_service.dart';
import '../../features/03_deck_management/data/datasources/anki_import_service.dart';

// Database
final databaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

// Core Services
final templateServiceProvider = Provider<ITemplateService>((ref) {
  return TemplateService();
});

final fsrsServiceProvider = Provider<IFSRSService>((ref) {
  return const FSRSService(desiredRetention: 0.9);
});

final gamificationServiceProvider = Provider<IGamificationService>((ref) {
  return GamificationService();
});

final ankiImportServiceProvider = Provider<IAnkiImportService>((ref) {
  return AnkiImportService();
});

// Settings
final desiredRetentionProvider = StateProvider<double>((ref) => 0.9);

// User preferences
final dailyStudyGoalProvider = StateProvider<int>((ref) => 20);
final enableGamificationProvider = StateProvider<bool>((ref) => true);
final studyReminderTimeProvider = StateProvider<DateTime?>((ref) => null);