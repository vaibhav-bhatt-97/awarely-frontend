// features/auth/presentation/bloc/auth_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/check_auth_status.dart';
import '../../domain/usecases/get_current_user.dart';
import '../../domain/usecases/login_anonymously.dart';
import '../../domain/usecases/login_with_email.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/register_with_email.dart'; // ✅ NEW
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginWithEmail _loginWithEmail;
  final RegisterWithEmail _registerWithEmail; // ✅ NEW
  final LoginAnonymously _loginAnonymously;
  final Logout _logout;
  final CheckAuthStatus _checkAuthStatus;
  final GetCurrentUser _getCurrentUser;

  AuthBloc({
    required LoginWithEmail loginWithEmail,
    required RegisterWithEmail registerWithEmail, // ✅ NEW
    required LoginAnonymously loginAnonymously,
    required Logout logout,
    required CheckAuthStatus checkAuthStatus,
    required GetCurrentUser getCurrentUser,
  })  : _loginWithEmail = loginWithEmail,
        _registerWithEmail = registerWithEmail, // ✅ NEW
        _loginAnonymously = loginAnonymously,
        _logout = logout,
        _checkAuthStatus = checkAuthStatus,
        _getCurrentUser = getCurrentUser,
        super(const AuthInitial()) {
    on<LoginWithEmailRequested>(_onLoginWithEmailRequested);
    on<RegisterWithEmailRequested>(_onRegisterWithEmailRequested); // ✅ NEW
    on<LoginAnonymouslyRequested>(_onLoginAnonymouslyRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<AuthStatusChecked>(_onAuthStatusChecked);
  }

  Future<void> _onLoginWithEmailRequested(
      LoginWithEmailRequested event,
      Emitter<AuthState> emit,
      ) async {
    emit(const AuthLoading());

    final result = await _loginWithEmail(
      email: event.email,
      password: event.password,
    );

    result.fold(
          (failure) => emit(AuthError(failure.message)),
          (user) => emit(Authenticated(user)),
    );
  }

  // ✅ NEW: Register handler
  Future<void> _onRegisterWithEmailRequested(
      RegisterWithEmailRequested event,
      Emitter<AuthState> emit,
      ) async {
    emit(const AuthLoading());

    final result = await _registerWithEmail(
      email: event.email,
      password: event.password,
    );

    result.fold(
          (failure) => emit(AuthError(failure.message)),
          (user) => emit(Authenticated(user)),
    );
  }

  Future<void> _onLoginAnonymouslyRequested(
      LoginAnonymouslyRequested event,
      Emitter<AuthState> emit,
      ) async {
    emit(const AuthLoading());

    final result = await _loginAnonymously();

    result.fold(
          (failure) => emit(AuthError(failure.message)),
          (user) => emit(Authenticated(user)),
    );
  }

  Future<void> _onLogoutRequested(
      LogoutRequested event,
      Emitter<AuthState> emit,
      ) async {
    emit(const AuthLoading());

    final result = await _logout();

    result.fold(
          (failure) => emit(AuthError(failure.message)),
          (_) => emit(const Unauthenticated()),
    );
  }

  Future<void> _onAuthStatusChecked(
      AuthStatusChecked event,
      Emitter<AuthState> emit,
      ) async {
    final result = await _checkAuthStatus();

    await result.fold(
          (failure) async => emit(const Unauthenticated()),
          (isAuthenticated) async {
        if (isAuthenticated) {
          final userResult = await _getCurrentUser();
          userResult.fold(
                (failure) => emit(const Unauthenticated()),
                (user) {
              if (user != null) {
                emit(Authenticated(user));
              } else {
                emit(const Unauthenticated());
              }
            },
          );
        } else {
          emit(const Unauthenticated());
        }
      },
    );
  }
}