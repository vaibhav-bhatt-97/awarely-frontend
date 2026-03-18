// core/presentation/bloc/app_init/app_init_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../features/auth/domain/usecases/check_auth_status.dart';
import 'app_init_event.dart';
import 'app_init_state.dart';

class AppInitBloc extends Bloc<AppInitEvent, AppInitState> {
  final CheckAuthStatus _checkAuthStatus;

  AppInitBloc({
    required CheckAuthStatus checkAuthStatus,
  })  : _checkAuthStatus = checkAuthStatus,
        super(const AppInitial()) {
    on<InitializeApp>(_onInitializeApp);
  }

  Future<void> _onInitializeApp(
      InitializeApp event,
      Emitter<AppInitState> emit,
      ) async {
    emit(const AppInitLoading());

    try {
      // Minimum splash time for branding
      await Future.delayed(const Duration(seconds: 2));

      // Check auth status
      final result = await _checkAuthStatus();

      result.fold(
            (failure) => emit(AppInitError(failure.message)),
            (isAuthenticated) => emit(AppInitialized(
          isAuthenticated: isAuthenticated,
        )),
      );
    } catch (e) {
      emit(AppInitError(e.toString()));
    }
  }
}