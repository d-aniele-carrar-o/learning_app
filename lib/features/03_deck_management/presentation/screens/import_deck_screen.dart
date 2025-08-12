import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import 'package:archive/archive.dart';
import 'dart:io';
import 'dart:convert';
import 'package:sqlite3/sqlite3.dart';
import '../providers/deck_providers.dart';
import '../../../../core/entities/note.dart' as entity;
import '../../../../core/entities/card.dart' as entity;

class ImportDeckScreen extends ConsumerStatefulWidget {
  const ImportDeckScreen({super.key});

  @override
  ConsumerState<ImportDeckScreen> createState() => _ImportDeckScreenState();
}

class _ImportDeckScreenState extends ConsumerState<ImportDeckScreen> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Import from Anki'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/decks'),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.file_upload_outlined,
              size: 80.w,
              color: Theme.of(context).colorScheme.primary,
            ),
            SizedBox(height: 24.h),
            Text(
              'Import Anki Decks',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            Text(
              'Select .apkg files from your device to import Anki decks into the learning app.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _selectFile,
              icon: _isLoading 
                ? SizedBox(
                    width: 20.w,
                    height: 20.w,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.folder_open),
              label: Text(_isLoading ? 'Processing...' : 'Select .apkg File'),
            ),
            SizedBox(height: 16.h),
            OutlinedButton(
              onPressed: () => context.go('/decks'),
              child: const Text('Cancel'),
            ),
            SizedBox(height: 32.h),
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Basic Anki import is now available!\nSelect .apkg files to import your decks.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectFile() async {
    try {
      setState(() => _isLoading = true);
      
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.any,
        allowMultiple: false,
      );
      
      if (result != null && result.files.single.path != null) {
        final filePath = result.files.single.path!;
        final fileName = result.files.single.name;
        
        if (!fileName.toLowerCase().endsWith('.apkg')) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Please select a .apkg file'),
                backgroundColor: Colors.orange,
              ),
            );
          }
          return;
        }
        
        await _processApkgFile(filePath);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error selecting file: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
  
  Future<void> _processApkgFile(String filePath) async {
    try {
      final file = File(filePath);
      final bytes = await file.readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);
      
      // Find collection.anki2 file
      final collectionFile = archive.files.firstWhere(
        (file) => file.name == 'collection.anki2',
        orElse: () => throw Exception('Invalid .apkg file: missing collection.anki2'),
      );
      
      // Extract and parse the SQLite database
      final dbBytes = collectionFile.content as List<int>;
      final tempDir = Directory.systemTemp.createTempSync();
      final tempDbFile = File('${tempDir.path}/collection.anki2');
      await tempDbFile.writeAsBytes(dbBytes);
      
      // Parse Anki database
      final ankiCards = await _parseAnkiDatabase(tempDbFile.path);
      
      if (ankiCards.isNotEmpty) {
        // Create deck with actual cards
        await _createDeckFromAnkiCards(
          filePath.split('/').last.replaceAll('.apkg', ''),
          ankiCards,
        );
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Imported ${ankiCards.length} cards successfully!'),
              backgroundColor: Colors.green,
            ),
          );
          context.go('/decks');
        }
      } else {
        throw Exception('No cards found in Anki deck');
      }
      
      // Cleanup
      await tempDir.delete(recursive: true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error processing file: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
  
  Future<List<Map<String, String>>> _parseAnkiDatabase(String dbPath) async {
    final db = sqlite3.open(dbPath);
    final cards = <Map<String, String>>[];
    
    try {
      // Query notes and their fields
      final result = db.select('''
        SELECT n.flds, m.flds as model_fields
        FROM notes n
        JOIN col c ON 1=1
        JOIN models m ON json_extract(c.models, '\$."' || n.mid || '".flds') IS NOT NULL
        LIMIT 50
      ''');
      
      for (final row in result) {
        final fields = (row['flds'] as String).split('\x1f');
        if (fields.length >= 2) {
          cards.add({
            'front': fields[0].replaceAll(RegExp(r'<[^>]*>'), ''), // Remove HTML
            'back': fields[1].replaceAll(RegExp(r'<[^>]*>'), ''),
          });
        }
      }
    } catch (e) {
      // Fallback: try simpler query
      try {
        final result = db.select('SELECT flds FROM notes LIMIT 50');
        for (final row in result) {
          final fields = (row['flds'] as String).split('\x1f');
          if (fields.length >= 2) {
            cards.add({
              'front': fields[0].replaceAll(RegExp(r'<[^>]*>'), ''),
              'back': fields[1].replaceAll(RegExp(r'<[^>]*>'), ''),
            });
          }
        }
      } catch (e2) {
        print('Error parsing Anki database: $e2');
      }
    } finally {
      db.dispose();
    }
    
    return cards;
  }
  
  Future<void> _createDeckFromAnkiCards(String fileName, List<Map<String, String>> ankiCards) async {
    try {
      final createDeckUseCase = ref.read(createDeckUseCaseProvider);
      final deckId = await createDeckUseCase(
        deckName: 'Imported: $fileName',
        subjectId: 1,
        description: 'Imported from Anki .apkg file',
      );
      
      // Create cards from Anki data
      final repository = ref.read(deckRepositoryProvider);
      final noteTypeId = await repository.createBasicNoteType();
      final templateId = await repository.createBasicCardTemplate(noteTypeId);
      
      for (final cardData in ankiCards) {
        final note = entity.Note(
          noteTypeId: noteTypeId,
          guid: 'anki_${DateTime.now().millisecondsSinceEpoch}_${ankiCards.indexOf(cardData)}',
          createdAt: DateTime.now(),
        );
        final noteId = await repository.createNote(note);
        
        await repository.createField(noteId, 'Front', cardData['front'] ?? 'No front content');
        await repository.createField(noteId, 'Back', cardData['back'] ?? 'No back content');
        
        final card = entity.Card(
          noteId: noteId,
          deckId: deckId,
          templateId: templateId,
          createdAt: DateTime.now(),
        );
        final cardId = await repository.createCard(card);
        
        // Create initial scheduling state for new card
        await repository.createInitialSchedulingState(cardId);
      }
      
      ref.invalidate(decksProvider);
    } catch (e) {
      print('Error creating deck from Anki cards: $e');
      rethrow;
    }
  }
}