// features/auth/domain/usecases/logout.dart

import '../../../../core/utils/typedef.dart';
import '../repositories/auth_repository.dart';

class Logout {
  final AuthRepository _repository;

  const Logout(this._repository);

  ResultVoid call() async {
    return await _repository.logout();
  }
}