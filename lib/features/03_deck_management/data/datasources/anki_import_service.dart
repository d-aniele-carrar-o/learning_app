import 'dart:io';
import 'dart:convert';
import 'package:archive/archive.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:path/path.dart' as p;
import '../../../../core/entities/deck.dart';
import '../../../../core/entities/note_type.dart';
import '../../../../core/entities/note.dart';
import '../../../../core/entities/field.dart';
import '../../../../core/entities/card_template.dart';
import '../../../../core/entities/card.dart';
import '../../../../core/utils/constants.dart';

class AnkiImportResult {
  final Deck deck;
  final List<NoteType> noteTypes;
  final List<Note> notes;
  final List<Field> fields;
  final List<CardTemplate> templates;
  final List<Card> cards;
  final Map<String, String> mediaFiles;

  AnkiImportResult({
    required this.deck,
    required this.noteTypes,
    required this.notes,
    required this.fields,
    required this.templates,
    required this.cards,
    required this.mediaFiles,
  });
}

abstract class IAnkiImportService {
  Future<AnkiImportResult> importApkgFile(File apkgFile);
  Future<void> storeImportedData(AnkiImportResult result, int deckId);
}

class AnkiImportService implements IAnkiImportService {
  @override
  Future<AnkiImportResult> importApkgFile(File apkgFile) async {
    // Extract .apkg file
    final bytes = await apkgFile.readAsBytes();
    final archive = ZipDecoder().decodeBytes(bytes);
    
    // Find collection file
    final collectionFile = archive.files.firstWhere(
      (file) => file.name == AppConstants.ankiCollectionFile,
    );
    
    // Create temporary database file
    final tempDir = Directory.systemTemp.createTempSync('anki_import');
    final dbFile = File(p.join(tempDir.path, 'collection.db'));
    await dbFile.writeAsBytes(collectionFile.content as List<int>);
    
    try {
      // Open Anki database
      final db = sqlite3.open(dbFile.path);
      
      // Parse deck information
      final deckData = _parseDeckData(db);
      final noteTypes = _parseNoteTypes(db);
      final notes = _parseNotes(db);
      final fields = _parseFields(db, notes);
      final templates = _parseTemplates(db, noteTypes);
      final cards = _parseCards(db, notes);
      final mediaFiles = _parseMediaFiles(archive);
      
      db.dispose();
      
      return AnkiImportResult(
        deck: deckData,
        noteTypes: noteTypes,
        notes: notes,
        fields: fields,
        templates: templates,
        cards: cards,
        mediaFiles: mediaFiles,
      );
    } finally {
      tempDir.deleteSync(recursive: true);
    }
  }

  @override
  Future<void> storeImportedData(AnkiImportResult result, int deckId) async {
    // Implementation would store all data to our database
    // This is a simplified version - full implementation would use repositories
  }

  Deck _parseDeckData(Database db) {
    final result = db.select('SELECT decks FROM col').first;
    final decksJson = jsonDecode(result['decks'] as String) as Map<String, dynamic>;
    final firstDeck = decksJson.values.first as Map<String, dynamic>;
    
    return Deck(
      subjectId: 1, // Will be overridden
      name: firstDeck['name'] as String,
      description: firstDeck['desc'] as String?,
      createdAt: DateTime.now(),
    );
  }

  List<NoteType> _parseNoteTypes(Database db) {
    final result = db.select('SELECT models FROM col').first;
    final modelsJson = jsonDecode(result['models'] as String) as Map<String, dynamic>;
    
    return modelsJson.values.map((model) {
      final modelData = model as Map<String, dynamic>;
      final fields = (modelData['flds'] as List).map((f) => f['name'] as String).toList();
      
      return NoteType(
        name: modelData['name'] as String,
        fields: fields,
      );
    }).toList();
  }

  List<Note> _parseNotes(Database db) {
    final results = db.select('SELECT id, mid, guid FROM notes');
    
    return results.map((row) => Note(
      noteTypeId: row['mid'] as int,
      guid: row['guid'] as String,
      createdAt: DateTime.now(),
    )).toList();
  }

  List<Field> _parseFields(Database db, List<Note> notes) {
    final results = db.select('SELECT id, flds FROM notes');
    final fields = <Field>[];
    
    for (final row in results) {
      final noteId = row['id'] as int;
      final fieldsData = (row['flds'] as String).split(String.fromCharCode(AppConstants.ankiFieldSeparator));
      
      for (int i = 0; i < fieldsData.length; i++) {
        fields.add(Field(
          noteId: noteId,
          fieldName: 'field_$i',
          content: fieldsData[i],
        ));
      }
    }
    
    return fields;
  }

  List<CardTemplate> _parseTemplates(Database db, List<NoteType> noteTypes) {
    // Simplified template parsing
    return noteTypes.expand((noteType) => [
      CardTemplate(
        noteTypeId: noteType.id!,
        name: 'Recognition',
        frontTemplate: '{{${noteType.fields.first}}}',
        backTemplate: '{{${noteType.fields.last}}}',
      ),
    ]).toList();
  }

  List<Card> _parseCards(Database db, List<Note> notes) {
    final results = db.select('SELECT nid, did, ord FROM cards');
    
    return results.map((row) => Card(
      noteId: row['nid'] as int,
      deckId: row['did'] as int,
      templateId: row['ord'] as int,
      createdAt: DateTime.now(),
    )).toList();
  }

  Map<String, String> _parseMediaFiles(Archive archive) {
    final mediaFile = archive.files.where((f) => f.name == AppConstants.ankiMediaFile).firstOrNull;
    if (mediaFile == null) return {};
    
    final mediaJson = utf8.decode(mediaFile.content as List<int>);
    return Map<String, String>.from(jsonDecode(mediaJson));
  }
}

