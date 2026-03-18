// features/auth/data/datasources/auth_local_datasource.dart

import '../../../../core/storage/storage_service.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUserSession({
    required String accessToken,
    required String refreshToken,
    required String userId,
  });

  Future<String?> getCachedUserId();

  Future<String?> getCachedAccessToken();

  Future<String?> getCachedRefreshToken();

  Future<void> clearCache();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SecureStorageService _storage;

  AuthLocalDataSourceImpl(this._storage);

  @override
  Future<void> cacheUserSession({
    required String accessToken,
    required String refreshToken,
    required String userId,
  }) async {
    await _storage.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
    await _storage.saveUserId(userId);
  }

  @override
  Future<String?> getCachedUserId() async {
    return await _storage.getUserId();
  }

  @override
  Future<String?> getCachedAccessToken() async {
    return await _storage.getAccessToken();
  }

  @override
  Future<String?> getCachedRefreshToken() async {
    return await _storage.getRefreshToken();
  }

  @override
  Future<void> clearCache() async {
    await _storage.clearAll();
  }
}