import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(tables: [
  Subjects,
  Decks,
  NoteTypes,
  Notes,
  Fields,
  CardTemplates,
  Cards,
  CardSchedulingStates,
  ReviewLogs,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'learning_app_db');
  }
}