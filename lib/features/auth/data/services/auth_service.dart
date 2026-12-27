import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<UserCredential> anonymousLogin() async {
    return await _auth.signInAnonymously();
  }

  Future<UserCredential> googleLogin() async {
    // Google implementation will be added next.
    throw UnimplementedError();
  }

  User? get currentUser => _auth.currentUser;

  Stream<User?> authStateChanges() {
    return _auth.authStateChanges();
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}