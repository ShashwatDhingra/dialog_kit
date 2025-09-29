import 'package:flutter/material.dart';
import '../configs/alert_dialog_config.dart';
import '../dialogs/alert_dialogs/alert_dialogs.dart';

/// Enum to identify the type of alert dialog to display
enum AlertDialogType {
  /// Confirmation / Yes-No dialog
  DK001,

  /// Newsletter subscription dialog
  DK002,
}

/// Centralized service to show alert dialogs
class AlertDialogService {
  /// Shows a specific alert dialog based on [dialogType].
  /// Uses [config] to pass all customization parameters.
  static Future<void> show({
    required BuildContext context,
    required AlertDialogType dialogType,
    required AlertDialogConfig config,
    bool barrierDismissible = true,
  }) async {
    switch (dialogType) {
      case AlertDialogType.DK001:
        final c = config as AlertDialog001Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => AlertDialog001(
            title: c.title,
            subtitle: c.subtitle,
            confirmText: c.confirmText,
            cancelText: c.cancelText,
            isDark: c.isDark,
            onConfirm: c.onConfirm,
            onCancel: c.onCancel,
            onClose: c.onClose,
          ),
        );
        break;

      case AlertDialogType.DK002:
        final c = config as AlertDialog002Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => AlertDialog002(
            title: c.title,
            subtitle: c.subtitle,
            subscribeText: c.subscribeText,
            isDark: c.isDark,
            onSubscribe: c.onSubscribe,
            onClose: c.onClose,
          ),
        );
        break;
    }
  }
}
