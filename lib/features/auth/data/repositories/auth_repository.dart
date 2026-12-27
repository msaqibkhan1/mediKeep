import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class AuthRepository {
  final AuthService _authService;

  AuthRepository(this._authService);

  Future<UserCredential> anonymousLogin() {
    return _authService.anonymousLogin();
  }

  Future<UserCredential> googleLogin() {
    return _authService.googleLogin();
  }

  User? get currentUser => _authService.currentUser;

  Stream<User?> authStateChanges() {
    return _authService.authStateChanges();
  }

  Future<void> logout() {
    return _authService.logout();
  }
}