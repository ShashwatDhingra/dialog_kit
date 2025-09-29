import 'package:flutter/material.dart';
import '../configs/no_internet_dialog_config.dart';
import '../dialogs/no_internet_dialogs/no_internet_dialogs.dart';

/// Enum to identify the specific no-internet dialog style to be displayed.
enum NoInternetDialogType {
  /// Simple dialog with icon, gradient background, and retry button.
  DK001,

  /// Dialog with image asset and retry button.
  DK002,

  /// Dialog with another image asset variant and retry button.
  DK003,
}

/// A centralized service class for displaying no-internet dialogs.
///
/// This service provides a consistent API for showing any of the three dialog
/// types, abstracting away the differences between each style and configuration.
class NoInternetDialogService {
  /// Displays a specific no-internet dialog based on the provided [dialogType].
  ///
  /// Requires a [BuildContext] to display the dialog and a [NoInternetDialogConfig]
  /// to provide all customization options for the chosen dialog type.
  static Future<void> show({
    required BuildContext context,
    required NoInternetDialogType dialogType,
    required NoInternetDialogConfig config,
    bool barrierDismissible = true,
  }) async {
    switch (dialogType) {
      case NoInternetDialogType.DK001:
        final c = config as NoInternetDialog001Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => NoInternetDialog001(
            title: c.title,
            subtitle: c.subtitle,
            buttonText: c.buttonText,
            dialogHeight: c.dialogHeight,
            iconSize: c.iconSize,
            icon: c.icon,
            iconColor: c.iconColor,
            buttonColor: c.buttonColor,
            backgroundGradient: c.backgroundGradient,
            isDark: c.isDark,
            onPressed: c.onPressed ?? _defaultOnPressed,
          ),
        );
        break;

      case NoInternetDialogType.DK002:
        final c = config as NoInternetDialog002Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => NoInternetDialog002(
            assetPath: c.assetPath,
            title: c.title,
            subtitle: c.subtitle,
            buttonText: c.buttonText,
            dialogHeight: c.dialogHeight,
            imageHeight: c.imageHeight,
            buttonColor: c.buttonColor,
            isDark: c.isDark,
            onPressed: c.onPressed ?? _defaultOnPressed,
          ),
        );
        break;

      case NoInternetDialogType.DK003:
        final c = config as NoInternetDialog003Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => NoInternetDialog003(
            assetPath: c.assetPath,
            title: c.title,
            subtitle: c.subtitle,
            buttonText: c.buttonText,
            dialogHeight: c.dialogHeight,
            imageHeight: c.imageHeight,
            buttonColor: c.buttonColor,
            isDark: c.isDark,
            onPressed: c.onPressed ?? _defaultOnPressed,
          ),
        );
        break;
    }
  }

  /// Default callback when no action is provided.
  static void _defaultOnPressed() {}
}
