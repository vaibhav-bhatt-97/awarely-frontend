// features/auth/domain/usecases/login_anonymously.dart

import '../../../../core/utils/typedef.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginAnonymously {
  final AuthRepository _repository;

  const LoginAnonymously(this._repository);

  ResultFuture<User> call() async {
    return await _repository.loginAnonymously();
  }
}