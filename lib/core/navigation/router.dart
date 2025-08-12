import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/01_onboarding/presentation/screens/welcome_screen.dart';
import '../../features/02_authentication/presentation/screens/auth_wrapper.dart';
import '../../features/03_deck_management/presentation/screens/deck_list_screen.dart';
import '../../features/03_deck_management/presentation/screens/create_deck_screen.dart';
import '../../features/03_deck_management/presentation/screens/import_deck_screen.dart';
import '../../features/04_study_session/presentation/screens/study_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const AuthWrapper(),
      ),
      GoRoute(
        path: '/welcome',
        name: 'welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/decks',
        name: 'decks',
        builder: (context, state) => const DeckListScreen(),
      ),
      GoRoute(
        path: '/create-deck',
        name: 'create-deck',
        builder: (context, state) => const CreateDeckScreen(),
      ),
      GoRoute(
        path: '/import-deck',
        name: 'import-deck',
        builder: (context, state) => const ImportDeckScreen(),
      ),
      GoRoute(
        path: '/study/:deckId',
        name: 'study',
        builder: (context, state) {
          final deckId = int.parse(state.pathParameters['deckId']!);
          return StudyScreen(deckId: deckId);
        },
      ),
    ],
  );
});