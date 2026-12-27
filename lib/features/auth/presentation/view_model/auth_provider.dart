import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/auth_repository.dart';
import '../../data/services/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.read(authServiceProvider));
});

final authProvider = AsyncNotifierProvider<AuthViewModel, User?>(
  AuthViewModel.new,
);

class AuthViewModel extends AsyncNotifier<User?> {
  late AuthRepository _repository;

  @override
  Future<User?> build() async {
    _repository = ref.read(authRepositoryProvider);
    return _repository.currentUser;
  }

  Future<void> anonymousLogin() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final result = await _repository.anonymousLogin();
      return result.user;
    });
  }

  Future<void> logout() async {
    await _repository.logout();
    state = const AsyncData(null);
  }
}
