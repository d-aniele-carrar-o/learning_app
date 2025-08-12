import 'dart:io';
import '../repositories/deck_repository.dart';
import '../../data/datasources/anki_import_service.dart';

class ImportAnkiDeckUseCase {
  final IDeckRepository _repository;
  final IAnkiImportService _importService;

  ImportAnkiDeckUseCase(this._repository, this._importService);

  Future<int> call(File apkgFile, int subjectId) async {
    final importResult = await _importService.importApkgFile(apkgFile);
    
    // Create deck from import result
    final deckId = await _repository.createDeck(importResult.deck.copyWith(
      subjectId: subjectId,
    ));
    
    // Store all imported data
    await _importService.storeImportedData(importResult, deckId);
    
    return deckId;
  }
}