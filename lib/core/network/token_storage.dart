import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class TokenStorage {
  Future<void> saveRefreshToken(String token);
  Future<String?> getRefreshToken();
  Future<void> clear();
}

class TokenStorageImpl implements TokenStorage {
  final FlutterSecureStorage _storage;

  static const _refreshKey = "refresh_token";

  TokenStorageImpl(this._storage);

  @override
  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: _refreshKey, value: token);
  }

  @override
  Future<String?> getRefreshToken() async {
    return _storage.read(key: _refreshKey);
  }

  @override
  Future<void> clear() async {
    await _storage.deleteAll();
  }
}
