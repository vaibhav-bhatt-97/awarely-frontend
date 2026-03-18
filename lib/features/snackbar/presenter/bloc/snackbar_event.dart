// core/presentation/bloc/snackbar_event.dart
import 'package:equatable/equatable.dart';

import '../../data/models/snackbar_data.dart';

abstract class SnackbarEvent extends Equatable {
  const SnackbarEvent();

  @override
  List<Object?> get props => [];
}

class ShowSnackbar extends SnackbarEvent {
  final SnackbarData data;

  const ShowSnackbar(this.data);

  @override
  List<Object?> get props => [data];
}

class HideSnackbar extends SnackbarEvent {
  const HideSnackbar();
}