import 'package:flutter/material.dart';

import '../dialogs/update_dialogs/update_dialogs.dart'; // Barrel.

/// An enum to identify the specific update dialog style to be displayed.
/// Each value corresponds to a uniquely designed dialog in the package.
enum UpdateDialog {
  /// The UpdateDialog001 with a smooth, curved banner.
  DK001,

  /// The UpdateDialog002 with a wavy banner and a feature list.
  DK002,

  /// The UpdateDialog003 with a bold, two-button layout.
  DK003,

  /// The UpdateDialog004 with a floating close button and a central message.
  DK004,
}

/// A centralized service class for displaying update dialogs.
///
/// This class provides a single, consistent entry point to show any of the
/// update dialogs, abstracting away the underlying implementation details
/// and promoting code reuse.
class UpdateDialogService {
  /// Displays a specific update dialog based on the provided [dialogType].
  ///
  /// This method intelligently selects the correct dialog widget and passes
  /// all necessary parameters. It offers a single, clean API for the user,
  /// regardless of which dialog they want to show.
  static Future<void> show({
    required BuildContext context,
    required UpdateDialog dialogType,
    String version = "1.0.1",
    List<String> updates = const [
      "Bug fixes",
      "New features",
      "Performance improvements",
    ],
    String title = "New Update is Available",
    String subtitle =
        "It seems you're using an older app version.\nUpdate for the newest features and experience.",
    String closeText = "CLOSE",
    String updateText = "GET IT NOW!",
    VoidCallback? onUpdate,
    VoidCallback? onCancel,
    VoidCallback? onClose,
    bool isDark = false,
    bool barrierDismissible = true,
  }) async {
    switch (dialogType) {
      case UpdateDialog.DK001:
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => UpdateDialog001(
            version: version,
            onClose: onClose,
            onUpdate: onUpdate,
            closeText: closeText,
            updateText: updateText,
            isDark: isDark,
          ),
        );
        break;

      case UpdateDialog.DK002:
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => UpdateDialog002(
            version: version,
            features: updates,
            onUpdate: onUpdate ?? () {},
            isDark: isDark,
          ),
        );
        break;

      case UpdateDialog.DK003:
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => UpdateDialog003(
            version: version,
            updates: updates,
            onCancel: onCancel,
            onUpdate: onUpdate ?? () {},
            isDark: isDark,
          ),
        );
        break;

      case UpdateDialog.DK004:
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => UpdateDialog004(
            onUpdate: onUpdate ?? () {},
            onClose: onClose,
            title: title,
            subtitle: subtitle,
            updateButtonText: updateText,
            isDark: isDark,
          ),
        );
        break;
    }
  }
}
