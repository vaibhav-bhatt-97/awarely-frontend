// core/presentation/bloc/snackbar_state.dart
import 'package:awarely/features/snackbar/data/models/snackbar_data.dart';
import 'package:equatable/equatable.dart';

abstract class SnackbarState extends Equatable {
  const SnackbarState();

  @override
  List<Object?> get props => [];
}

class SnackbarInitial extends SnackbarState {
  const SnackbarInitial();
}

class SnackbarVisible extends SnackbarState {
  final SnackbarData data;

  const SnackbarVisible(this.data);

  @override
  List<Object?> get props => [data];
}

class SnackbarHidden extends SnackbarState {
  const SnackbarHidden();
}