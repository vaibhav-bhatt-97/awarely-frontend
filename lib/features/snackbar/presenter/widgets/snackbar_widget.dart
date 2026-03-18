// core/presentation/widgets/app_snackbar.dart
import 'package:awarely/features/snackbar/data/models/snackbar_data.dart';
import 'package:awarely/features/snackbar/data/models/snackbar_types.dart';
import 'package:flutter/material.dart';

class AppSnackbar {
  static SnackBar build(SnackbarData data) {
    final config = _getSnackbarConfig(data.type);

    return SnackBar(
      content: Row(
        children: [
          Icon(
            data.customIcon ?? config.icon,
            color: Colors.white,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              data.message,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: config.backgroundColor,
      duration: data.duration,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.all(16),
      action: data.actionLabel != null
          ? SnackBarAction(
        label: data.actionLabel!,
        textColor: Colors.white,
        onPressed: data.onActionPressed ?? () {},
      )
          : null,
      elevation: 6,
    );
  }

  static _SnackbarConfig _getSnackbarConfig(SnackbarType type) {
    switch (type) {
      case SnackbarType.success:
        return _SnackbarConfig(
          icon: Icons.check_circle,
          backgroundColor: const Color(0xFF4CAF50), // Green
        );
      case SnackbarType.error:
        return _SnackbarConfig(
          icon: Icons.error,
          backgroundColor: const Color(0xFFF44336), // Red
        );
      case SnackbarType.warning:
        return _SnackbarConfig(
          icon: Icons.warning,
          backgroundColor: const Color(0xFFFF9800), // Orange
        );
      case SnackbarType.info:
        return _SnackbarConfig(
          icon: Icons.info,
          backgroundColor: const Color(0xFF2196F3), // Blue
        );
    }
  }
}

class _SnackbarConfig {
  final IconData icon;
  final Color backgroundColor;

  _SnackbarConfig({
    required this.icon,
    required this.backgroundColor,
  });
}