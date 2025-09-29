import 'package:flutter/material.dart';

/// Base abstract class for No Internet dialog configs.
abstract class NoInternetDialogConfig {}

/// Configuration class for `NoInternetDialog001`.
/// Use this to provide all necessary parameters via the service.
class NoInternetDialog001Config extends NoInternetDialogConfig {
  /// Main title text.
  final String title;

  /// Subtitle describing the issue.
  final String subtitle;

  /// Text for the retry button.
  final String buttonText;

  /// Height of the dialog container.
  final double dialogHeight;

  /// Size of the icon.
  final double iconSize;

  /// Icon to display (default is [Icons.wifi_off]).
  final IconData icon;

  /// Color of the icon.
  final Color iconColor;

  /// Color of the retry button.
  final Color buttonColor;

  /// Background gradient of the dialog container.
  final Gradient backgroundGradient;

  /// Whether to display the dialog in dark mode.
  final bool isDark;

  /// Callback when retry button is pressed.
  final VoidCallback? onPressed;

  NoInternetDialog001Config({
    this.title = "No internet connection",
    this.subtitle = "Please check your internet connection and try again",
    this.buttonText = "Retry",
    this.dialogHeight = 400,
    this.iconSize = 48,
    this.icon = Icons.wifi_off,
    this.iconColor = const Color(0xFFE57373),
    this.buttonColor = const Color(0xFFE57373),
    this.backgroundGradient = const LinearGradient(
      colors: [Color(0xFFFDE2E4), Color(0xFFFAD2CF)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    this.isDark = false,
    this.onPressed,
  });
}

/// Configuration class for `NoInternetDialog002`.
/// Use this to provide all necessary parameters via the service.
class NoInternetDialog002Config extends NoInternetDialogConfig {
  /// Path to image asset. Package is automatically set if it starts with 'dk_assets/images/'.
  final String assetPath;

  /// Main title text.
  final String title;

  /// Subtitle describing the issue.
  final String subtitle;

  /// Text for the retry button.
  final String buttonText;

  /// Height of the dialog container.
  final double dialogHeight;

  /// Height of the image inside the dialog.
  final double imageHeight;

  /// Color of the retry button.
  final Color buttonColor;

  /// Whether to display the dialog in dark mode.
  final bool isDark;

  /// Callback when retry button is pressed.
  final VoidCallback? onPressed;

  NoInternetDialog002Config({
    this.assetPath = 'lib/dk_assets/images/no_internet_1.png',
    this.title = "Whoops",
    this.subtitle =
        "It looks like you’re offline.\nPlease check your internet connection and try again.",
    this.buttonText = "Retry",
    this.dialogHeight = 400,
    this.imageHeight = 120,
    this.buttonColor = const Color(0xFFE57373),
    this.isDark = false,
    this.onPressed,
  });
}

/// Configuration class for `NoInternetDialog003`.
/// Use this to provide all necessary parameters via the service.
class NoInternetDialog003Config extends NoInternetDialogConfig {
  /// Path to image asset. Package is automatically set if it starts with 'dk_assets/images/'.
  final String assetPath;

  /// Main title text.
  final String title;

  /// Subtitle describing the issue.
  final String subtitle;

  /// Text for the retry button.
  final String buttonText;

  /// Height of the dialog container.
  final double dialogHeight;

  /// Height of the image inside the dialog.
  final double imageHeight;

  /// Color of the retry button.
  final Color buttonColor;

  /// Whether to display the dialog in dark mode.
  final bool isDark;

  /// Callback when retry button is pressed.
  final VoidCallback? onPressed;

  NoInternetDialog003Config({
    this.assetPath = 'lib/dk_assets/images/no_internet_2.png',
    this.title = 'Lost Connection',
    this.subtitle =
        'Whoops... no internet connection found. Check your connection.',
    this.buttonText = 'Try Again',
    this.dialogHeight = 400,
    this.imageHeight = 110,
    this.buttonColor = Colors.blue,
    this.isDark = false,
    this.onPressed,
  });
}
