// core/presentation/bloc/app_init/app_init_event.dart

import 'package:equatable/equatable.dart';

sealed class AppInitEvent extends Equatable {
  const AppInitEvent();

  @override
  List<Object?> get props => [];
}

class InitializeApp extends AppInitEvent {
  const InitializeApp();
}