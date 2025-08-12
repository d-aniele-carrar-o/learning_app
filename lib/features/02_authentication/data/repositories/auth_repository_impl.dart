import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements IAuthRepository {
  String? _currentUserId;
  bool _isAuthenticated = false;

  @override
  Future<bool> get isAuthenticated async => _isAuthenticated;

  @override
  Future<String?> get currentUserId async => _currentUserId;

  @override
  Future<void> signInAnonymously() async {
    // Simulate anonymous authentication
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUserId = 'anonymous_user_${DateTime.now().millisecondsSinceEpoch}';
    _isAuthenticated = true;
  }

  @override
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _currentUserId = null;
    _isAuthenticated = false;
  }

  @override
  Stream<bool> get authStateChanges {
    // Simple stream implementation
    return Stream.value(_isAuthenticated);
  }
}