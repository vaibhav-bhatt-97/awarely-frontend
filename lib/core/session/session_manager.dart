
import 'domain/repositories/session_repository.dart';

class SessionManager {
  final SessionRepository _repository;
  String? _accessToken;

  SessionManager(this._repository);

  String? get accessToken => _accessToken;

  void setAccessToken(String token) {
    _accessToken = token;
  }

  void clearSession() {
    _accessToken = null;
  }

  bool get isLoggedIn => _accessToken != null;

  Future<void> login() async {
    final token = await _repository.login();
    _accessToken = token;
  }
}
