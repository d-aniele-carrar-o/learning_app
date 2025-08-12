import 'package:drift/drift.dart';

class Subjects extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().unique()();
  DateTimeColumn get createdAt => dateTime()();
}

class Decks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get subjectId => integer().references(Subjects, #id)();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

class NoteTypes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().unique()();
  TextColumn get fieldsJson => text()(); // JSON array of field names
}

class Notes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get noteTypeId => integer().references(NoteTypes, #id)();
  TextColumn get guid => text()(); // For syncing
  DateTimeColumn get createdAt => dateTime()();
}

class Fields extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get noteId => integer().references(Notes, #id)();
  TextColumn get fieldName => text()();
  TextColumn get content => text()();
}

class CardTemplates extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get noteTypeId => integer().references(NoteTypes, #id)();
  TextColumn get name => text()();
  TextColumn get frontTemplate => text()();
  TextColumn get backTemplate => text()();
}

class Cards extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get noteId => integer().references(Notes, #id)();
  IntColumn get deckId => integer().references(Decks, #id)();
  IntColumn get templateId => integer().references(CardTemplates, #id)();
  DateTimeColumn get createdAt => dateTime()();
}

class CardSchedulingStates extends Table {
  IntColumn get cardId => integer().references(Cards, #id)();
  DateTimeColumn get due => dateTime()();
  RealColumn get stability => real()();
  RealColumn get difficulty => real()();
  IntColumn get lapses => integer()();
  IntColumn get state => integer()(); // New, Learning, Review, Relearning

  @override
  Set<Column> get primaryKey => {cardId};
}

class ReviewLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get cardId => integer().references(Cards, #id)();
  DateTimeColumn get reviewTime => dateTime()();
  IntColumn get rating => integer()(); // 1=Again, 2=Hard, 3=Good, 4=Easy
  IntColumn get durationMs => integer()();
}