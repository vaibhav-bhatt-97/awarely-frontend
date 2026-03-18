// core/presentation/bloc/snackbar_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'snackbar_event.dart';
import 'snackbar_state.dart';

class SnackbarBloc extends Bloc<SnackbarEvent, SnackbarState> {
  SnackbarBloc() : super(const SnackbarInitial()) {
    on<ShowSnackbar>(_onShowSnackbar);
    on<HideSnackbar>(_onHideSnackbar);
  }

  void _onShowSnackbar(ShowSnackbar event, Emitter<SnackbarState> emit) {
    emit(SnackbarVisible(event.data));
  }

  void _onHideSnackbar(HideSnackbar event, Emitter<SnackbarState> emit) {
    emit(const SnackbarHidden());
  }
}