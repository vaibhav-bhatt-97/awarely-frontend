// injection_container.dart

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Core
import 'core/config/supabase_config.dart';
import 'core/network/api_manager.dart';
import 'core/network/api_routes.dart';
import 'core/network/token_storage.dart';
import 'core/services/snackbar_services.dart';

// Core BLoCs
import 'core/presentation/bloc/app_init/app_init_bloc.dart';

// Features - Auth
import 'core/storage/storage_service.dart';
import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/check_auth_status.dart';
import 'features/auth/domain/usecases/get_current_user.dart';
import 'features/auth/domain/usecases/login_anonymously.dart';
import 'features/auth/domain/usecases/login_with_email.dart';
import 'features/auth/domain/usecases/logout.dart';
import 'features/auth/domain/usecases/register_with_email.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

// Features - Snackbar
import 'features/home/data/datasources/news_local_datasource.dart';
import 'features/home/data/datasources/news_remote_datasource.dart';
import 'features/home/data/repositories/news_repository_impl.dart';
import 'features/home/domain/repositories/news_repository.dart';
import 'features/home/domain/usecases/get_articles.dart';
import 'features/home/domain/usecases/save_article.dart';
import 'features/home/domain/usecases/unsave_article.dart';
import 'features/home/presentation/bloc/home_bloc.dart';
import 'features/snackbar/presenter/bloc/snackbar_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await _initializeExternalDependencies();
  _registerCoreServices();
  _registerAuth();
  _registerSnackbar();
  _registerHome();
}

// ═══════════════════════════════════════════════════════════
// EXTERNAL DEPENDENCIES
// ═══════════════════════════════════════════════════════════

Future<void> _initializeExternalDependencies() async {
  // Supabase
  await Supabase.initialize(
    url: SupabaseConfig.supabaseUrl,
    anonKey: SupabaseConfig.supabaseAnonKey,
    debug: true,
  );

  sl.registerLazySingleton<SupabaseClient>(
        () => Supabase.instance.client,
  );

  // Flutter Secure Storage
  sl.registerLazySingleton<FlutterSecureStorage>(
        () => const FlutterSecureStorage(
      aOptions: AndroidOptions(
        encryptedSharedPreferences: true,
      ),
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock,
      ),
    ),
  );

  // Scaffold Messenger Key
  sl.registerLazySingleton<GlobalKey<ScaffoldMessengerState>>(
        () => GlobalKey<ScaffoldMessengerState>(),
  );

  // Dio
  sl.registerLazySingleton<Dio>(
        () => Dio(
      BaseOptions(
        baseUrl: ApiRoutes.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    )..interceptors.addAll([
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
      ),
    ]),
  );

  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
}

// ═══════════════════════════════════════════════════════════
// CORE SERVICES
// ═══════════════════════════════════════════════════════════

void _registerCoreServices() {
  sl.registerLazySingleton<SecureStorageService>(
        () => SecureStorageService(sl<FlutterSecureStorage>()),
  );

  sl.registerLazySingleton<TokenStorage>(
        () => TokenStorageImpl(sl<FlutterSecureStorage>()),
  );

  sl.registerLazySingleton<ApiManager>(
        () => ApiManager(sl<Dio>()),
  );

  sl.registerLazySingleton<SnackbarService>(
        () => SnackbarService(sl<GlobalKey<ScaffoldMessengerState>>()),
  );
}

// ═══════════════════════════════════════════════════════════
// FEATURE: AUTHENTICATION
// ═══════════════════════════════════════════════════════════

void _registerAuth() {
  // BLoCs
  sl.registerFactory<AppInitBloc>(
        () => AppInitBloc(
      checkAuthStatus: sl(),
    ),
  );

  sl.registerFactory<AuthBloc>(
        () => AuthBloc(
      loginWithEmail: sl(),
      registerWithEmail: sl(),
      loginAnonymously: sl(),
      logout: sl(),
      checkAuthStatus: sl(),
      getCurrentUser: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => LoginWithEmail(sl()));
  sl.registerLazySingleton(() => RegisterWithEmail(sl()));
  sl.registerLazySingleton(() => LoginAnonymously(sl()));
  sl.registerLazySingleton(() => Logout(sl()));
  sl.registerLazySingleton(() => CheckAuthStatus(sl()));
  sl.registerLazySingleton(() => GetCurrentUser(sl()));

  // Repository - ✅ NOW PASSES SUPABASE CLIENT
  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      supabase: sl<SupabaseClient>(), // ✅ ADD THIS
    ),
  );

  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<AuthLocalDataSource>(
        () => AuthLocalDataSourceImpl(sl<SecureStorageService>()),
  );
}

// ═══════════════════════════════════════════════════════════
// FEATURE: SNACKBAR
// ═══════════════════════════════════════════════════════════

void _registerSnackbar() {
  sl.registerFactory<SnackbarBloc>(() => SnackbarBloc());
}

// ═══════════════════════════════════════════════════════════
// FEATURE: HOME
// ═══════════════════════════════════════════════════════════

void _registerHome() {
  // BLoCs
  sl.registerFactory<HomeBloc>(
        () => HomeBloc(
      getArticles: sl(),
      saveArticle: sl(),
      unsaveArticle: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetArticles(sl()));
  sl.registerLazySingleton(() => SaveArticle(sl()));
  sl.registerLazySingleton(() => UnsaveArticle(sl()));

  // Repository
  sl.registerLazySingleton<NewsRepository>(
        () => NewsRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // Data Sources
  sl.registerLazySingleton<NewsRemoteDataSource>(
        () => NewsRemoteDataSourceImpl(sl<ApiManager>()),
  );

  sl.registerLazySingleton<NewsLocalDataSource>(
        () => NewsLocalDataSourceImpl(sl<SharedPreferences>()),
  );
}