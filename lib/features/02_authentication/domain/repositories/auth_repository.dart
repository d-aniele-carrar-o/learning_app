abstract class IAuthRepository {
  Future<bool> get isAuthenticated;
  Future<String?> get currentUserId;
  Future<void> signInAnonymously();
  Future<void> signOut();
  Stream<bool> get authStateChanges;
}