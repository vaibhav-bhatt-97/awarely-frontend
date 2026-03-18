// features/auth/domain/usecases/login_with_email.dart

import '../../../../core/utils/typedef.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginWithEmail {
  final AuthRepository _repository;

  const LoginWithEmail(this._repository);

  ResultFuture<User> call({
    required String email,
    required String password,
  }) async {
    return await _repository.loginWithEmail(
      email: email,
      password: password,
    );
  }
}