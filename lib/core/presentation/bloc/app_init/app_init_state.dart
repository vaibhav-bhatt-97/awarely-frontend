// core/presentation/bloc/app_init/app_init_state.dart

import 'package:equatable/equatable.dart';

sealed class AppInitState extends Equatable {
  const AppInitState();

  @override
  List<Object?> get props => [];
}

class AppInitial extends AppInitState {
  const AppInitial();
}

class AppInitLoading extends AppInitState {
  const AppInitLoading();
}

class AppInitialized extends AppInitState {
  final bool isAuthenticated;

  const AppInitialized({
    required this.isAuthenticated,
  });

  @override
  List<Object?> get props => [isAuthenticated];
}

class AppInitError extends AppInitState {
  final String message;

  const AppInitError(this.message);

  @override
  List<Object?> get props => [message];
}