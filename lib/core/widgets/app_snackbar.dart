import 'package:flutter/material.dart';
import '../constants.dart';

void showAppSnackbar({
  required BuildContext context,
  required String message,
  SnackbarType type = SnackbarType.info,
  Duration duration = const Duration(seconds: 3),
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final colors = {
    SnackbarType.success: Colors.green,
    SnackbarType.error: Colors.red,
    SnackbarType.warning: Colors.orange,
    SnackbarType.info: AppConstants.primaryGreen,
  };

  final icons = {
    SnackbarType.success: Icons.check_circle,
    SnackbarType.error: Icons.error,
    SnackbarType.warning: Icons.warning,
    SnackbarType.info: Icons.info,
  };

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Icon(
            icons[type],
            color: Colors.white,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      backgroundColor: colors[type],
      duration: duration,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      action: actionLabel != null && onAction != null
          ? SnackBarAction(
              label: actionLabel,
              textColor: Colors.white,
              onPressed: onAction,
            )
          : null,
    ),
  );
}

void showSuccessSnackbar(BuildContext context, String message) {
  showAppSnackbar(
    context: context,
    message: message,
    type: SnackbarType.success,
  );
}

void showErrorSnackbar(BuildContext context, String message) {
  showAppSnackbar(
    context: context,
    message: message,
    type: SnackbarType.error,
  );
}

void showWarningSnackbar(BuildContext context, String message) {
  showAppSnackbar(
    context: context,
    message: message,
    type: SnackbarType.warning,
  );
}

void showInfoSnackbar(BuildContext context, String message) {
  showAppSnackbar(
    context: context,
    message: message,
    type: SnackbarType.info,
  );
}

enum SnackbarType {
  success,
  error,
  warning,
  info,
}
