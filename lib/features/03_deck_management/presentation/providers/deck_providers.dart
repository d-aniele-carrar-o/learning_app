import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/entities/deck.dart';
import '../../../../core/entities/subject.dart';
import '../../data/repositories/deck_repository_impl.dart';
import '../../domain/repositories/deck_repository.dart';
import '../../domain/usecases/get_decks_usecase.dart';
import '../../domain/usecases/create_deck_usecase.dart';
import '../../domain/usecases/delete_deck_usecase.dart';

final deckRepositoryProvider = Provider<IDeckRepository>((ref) {
  final database = ref.watch(databaseProvider);
  return DeckRepositoryImpl(database);
});

final getDecksUseCaseProvider = Provider<GetDecksUseCase>((ref) {
  final repository = ref.watch(deckRepositoryProvider);
  return GetDecksUseCase(repository);
});

final createDeckUseCaseProvider = Provider<CreateDeckUseCase>((ref) {
  final repository = ref.watch(deckRepositoryProvider);
  return CreateDeckUseCase(repository);
});

final deleteDeckUseCaseProvider = Provider<DeleteDeckUseCase>((ref) {
  final repository = ref.watch(deckRepositoryProvider);
  return DeleteDeckUseCase(repository);
});

final createSubjectUseCaseProvider = Provider<CreateSubjectUseCase>((ref) {
  final repository = ref.watch(deckRepositoryProvider);
  return CreateSubjectUseCase(repository);
});

final decksProvider = FutureProvider<List<Deck>>((ref) async {
  final useCase = ref.watch(getDecksUseCaseProvider);
  return await useCase();
});

final subjectsProvider = FutureProvider<List<Subject>>((ref) async {
  final repository = ref.watch(deckRepositoryProvider);
  return await repository.getAllSubjects();
});