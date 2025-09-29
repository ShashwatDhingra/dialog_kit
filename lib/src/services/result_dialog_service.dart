import 'package:flutter/material.dart';

import '../dialogs/result_dialogs/result_dialogs.dart';

/// An enum to identify the specific result dialog style to be displayed.
enum ResultDialog {
  /// The ResultDialog001 with a full-width background and a large icon/image.
  DK001,

  /// The ResultDialog002 with a prominent circular, glowing icon.
  DK002,
}

/// A centralized service class for displaying result dialogs.
///
/// This service provides a single, consistent API for showing success or
/// failure dialogs, abstracting away the differences between each style.
class ResultDialogService {
  /// Displays a specific result dialog based on the provided [dialogType].
  ///
  /// The method requires a [BuildContext] to know where to display the dialog
  /// in the widget tree. This explicit dependency ensures the function will
  /// always have a valid context to run against.
  static Future<void> show({
    required BuildContext context,
    required ResultDialog dialogType,
    bool isSuccess = true,
    String message = "Operation completed successfully.",
    String buttonText = "OK",
    String title = "Success!",
    Color? bgColor,
    String? imagePath,
    VoidCallback? onPressed,
    bool isDark = false,
    bool barrierDismissible = true,
  }) async {
    switch (dialogType) {
      case ResultDialog.DK001:
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => ResultDialog001(
            isSuccess: isSuccess,
            message: message,
            buttonText: buttonText,
            bgColor: bgColor,
            onPressed: onPressed,
            imagePath: imagePath,
            isDark: isDark,
          ),
        );
        break;

      case ResultDialog.DK002:
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => ResultDialog002(
            isSuccess: isSuccess,
            title: title,
            message: message,
            buttonText: buttonText,
            onPressed: onPressed,
            isDark: isDark,
          ),
        );
        break;
    }
  }
}
