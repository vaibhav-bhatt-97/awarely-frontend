// features/auth/data/repositories/auth_repository_impl.dart

import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide User;
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/typedef.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final SupabaseClient _supabase;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
    required SupabaseClient supabase,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource,
        _supabase = supabase;

  @override
  ResultFuture<User> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remoteDataSource.loginWithEmail(
        email: email,
        password: password,
      );

      // ✅ Save tokens after successful login
      final session = _supabase.auth.currentSession;
      if (session != null) {
        await _localDataSource.cacheUserSession(
          accessToken: session.accessToken,
          refreshToken: session.refreshToken ?? '',
          userId: user.id,
        );
      }

      return Right(user.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  ResultFuture<User> registerWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remoteDataSource.registerWithEmail(
        email: email,
        password: password,
      );

      // ✅ Save tokens after successful registration
      final session = _supabase.auth.currentSession;
      if (session != null) {
        await _localDataSource.cacheUserSession(
          accessToken: session.accessToken,
          refreshToken: session.refreshToken ?? '',
          userId: user.id,
        );
      }

      return Right(user.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  ResultFuture<User> loginAnonymously() async {
    try {
      final user = await _remoteDataSource.loginAnonymously();

      // ✅ Save tokens after anonymous login
      final session = _supabase.auth.currentSession;
      if (session != null) {
        await _localDataSource.cacheUserSession(
          accessToken: session.accessToken,
          refreshToken: session.refreshToken ?? '',
          userId: user.id,
        );
      }

      return Right(user.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  ResultVoid logout() async {
    try {
      await _remoteDataSource.logout();

      // ✅ Clear tokens on logout
      await _localDataSource.clearCache();

      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  ResultFuture<User?> getCurrentUser() async {
    try {
      final user = await _remoteDataSource.getCurrentUser();

      return Right(user?.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  ResultFuture<bool> checkAuthStatus() async {
    try {
      final user = await _remoteDataSource.getCurrentUser();

      return Right(user != null);
    } catch (e) {
      return const Right(false);
    }
  }

  @override
  Stream<User?> get authStateChanges {
    return _remoteDataSource.authStateChanges.map(
          (userModel) => userModel?.toEntity(),
    );
  }
}