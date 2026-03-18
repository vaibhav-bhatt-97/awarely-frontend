// features/auth/domain/usecases/check_auth_status.dart

import '../../../../core/utils/typedef.dart';
import '../repositories/auth_repository.dart';

class CheckAuthStatus {
  final AuthRepository _repository;

  const CheckAuthStatus(this._repository);

  ResultFuture<bool> call() async {
    return await _repository.checkAuthStatus();
  }
}