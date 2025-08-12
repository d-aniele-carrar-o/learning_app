import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import '../db/database.dart';
import '../db/tables.dart';
import '../services/logging_service.dart';

// Singleton database instance
AppDatabase? _database;

// Core service providers
final loggingServiceProvider = Provider<ILoggingService>((ref) {
  return LoggingService();
});

final databaseProvider = Provider<AppDatabase>((ref) {
  return _database ??= AppDatabase();
});

// Initialize core services
Future<void> initializeServices() async {
  try {
    // Configure drift to suppress multiple database warnings in development
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    
    // Initialize database singleton
    _database ??= AppDatabase();
    
    // Create default subjects if none exist
    await _createDefaultData(_database!);
    
    print('[INFO] Core services initialized successfully');
  } catch (e, stackTrace) {
    print('[ERROR] Failed to initialize services: $e');
    print(stackTrace);
    rethrow;
  }
}

Future<void> _createDefaultData(AppDatabase db) async {
  try {
    // Check if we have any subjects
    final subjects = await db.select(db.subjects).get();
    
    if (subjects.isEmpty) {
      // Create default subject
      await db.into(db.subjects).insert(
        SubjectsCompanion.insert(
          name: 'Languages',
          createdAt: DateTime.now(),
        ),
      );
      
      print('[INFO] Created default subject: Languages');
    }
  } catch (e) {
    print('[WARNING] Could not create default data: $e');
  }
}