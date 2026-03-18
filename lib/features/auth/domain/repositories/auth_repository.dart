// features/auth/domain/repositories/auth_repository.dart

import '../../../../core/utils/typedef.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  ResultFuture<User> loginWithEmail({
    required String email,
    required String password,
  });

  // ✅ NEW: Registration method
  ResultFuture<User> registerWithEmail({
    required String email,
    required String password,
  });

  ResultFuture<User> loginAnonymously();

  ResultVoid logout();

  ResultFuture<User?> getCurrentUser();

  ResultFuture<bool> checkAuthStatus();

  Stream<User?> get authStateChanges;
}