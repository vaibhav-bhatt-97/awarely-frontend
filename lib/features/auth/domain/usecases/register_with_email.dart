// features/auth/domain/usecases/register_with_email.dart

import '../../../../core/utils/typedef.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterWithEmail {
  final AuthRepository _repository;

  const RegisterWithEmail(this._repository);

  ResultFuture<User> call({
    required String email,
    required String password,
  }) async {
    return await _repository.registerWithEmail(
      email: email,
      password: password,
    );
  }
}