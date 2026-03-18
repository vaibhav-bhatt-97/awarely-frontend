// core/utils/snackbar_service.dart
import 'package:flutter/material.dart';

import '../../features/snackbar/data/models/snackbar_data.dart';
import '../../features/snackbar/presenter/widgets/snackbar_widget.dart';

class SnackbarService {
  final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey;

  SnackbarService(this.scaffoldMessengerKey);

  void show(SnackbarData data) {
    scaffoldMessengerKey.currentState?.showSnackBar(
      AppSnackbar.build(data),
    );
  }

  void showSuccess(String message, {String? actionLabel, VoidCallback? onAction}) {
    show(SnackbarData.success(
      message,
      actionLabel: actionLabel,
      onActionPressed: onAction,
    ));
  }

  void showError(String message, {String? actionLabel, VoidCallback? onAction}) {
    show(SnackbarData.error(
      message,
      actionLabel: actionLabel,
      onActionPressed: onAction,
    ));
  }

  void showWarning(String message, {String? actionLabel, VoidCallback? onAction}) {
    show(SnackbarData.warning(
      message,
      actionLabel: actionLabel,
      onActionPressed: onAction,
    ));
  }

  void showInfo(String message, {String? actionLabel, VoidCallback? onAction}) {
    show(SnackbarData.info(
      message,
      actionLabel: actionLabel,
      onActionPressed: onAction,
    ));
  }

  void hide() {
    scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
  }
}