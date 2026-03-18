
import 'package:awarely/features/snackbar/data/models/snackbar_types.dart';
import 'package:flutter/material.dart';

class SnackbarData {
  final String message;
  final SnackbarType type;
  final Duration duration;
  final String? actionLabel;
  final VoidCallback? onActionPressed;
  final IconData? customIcon;

  const SnackbarData({
    required this.message,
    required this.type,
    this.duration = const Duration(seconds: 3),
    this.actionLabel,
    this.onActionPressed,
    this.customIcon,
  });

  // Helper constructors
  factory SnackbarData.success(
      String message, {
        Duration? duration,
        String? actionLabel,
        VoidCallback? onActionPressed,
      }) {
    return SnackbarData(
      message: message,
      type: SnackbarType.success,
      duration: duration ?? const Duration(seconds: 3),
      actionLabel: actionLabel,
      onActionPressed: onActionPressed,
    );
  }

  factory SnackbarData.error(
      String message, {
        Duration? duration,
        String? actionLabel,
        VoidCallback? onActionPressed,
      }) {
    return SnackbarData(
      message: message,
      type: SnackbarType.error,
      duration: duration ?? const Duration(seconds: 4),
      actionLabel: actionLabel,
      onActionPressed: onActionPressed,
    );
  }

  factory SnackbarData.warning(
      String message, {
        Duration? duration,
        String? actionLabel,
        VoidCallback? onActionPressed,
      }) {
    return SnackbarData(
      message: message,
      type: SnackbarType.warning,
      duration: duration ?? const Duration(seconds: 3),
      actionLabel: actionLabel,
      onActionPressed: onActionPressed,
    );
  }

  factory SnackbarData.info(
      String message, {
        Duration? duration,
        String? actionLabel,
        VoidCallback? onActionPressed,
      }) {
    return SnackbarData(
      message: message,
      type: SnackbarType.info,
      duration: duration ?? const Duration(seconds: 3),
      actionLabel: actionLabel,
      onActionPressed: onActionPressed,
    );
  }
}