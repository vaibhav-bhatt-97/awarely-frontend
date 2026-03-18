// features/auth/domain/usecases/get_current_user.dart

import '../../../../core/utils/typedef.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class GetCurrentUser {
  final AuthRepository _repository;

  const GetCurrentUser(this._repository);

  ResultFuture<User?> call() async {
    return await _repository.getCurrentUser();
  }
}