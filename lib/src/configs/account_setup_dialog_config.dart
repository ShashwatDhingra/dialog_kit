import 'package:flutter/material.dart';

/// Base class for all alert dialog configurations
abstract class AccountSetupDialogConfig {}

/// ========================
/// 001: OTP / Account Verification Dialog Config
/// ========================
class AccountSetupDialog001Config extends AccountSetupDialogConfig {
  /// Dialog title displayed above OTP fields
  final String title;

  /// Dialog subtitle/description
  final String subtitle;

  /// Highlighted text in subtitle (bold)
  final String highlightedText;

  /// Changeable action text in subtitle (blue color)
  final String changeText;

  /// Icon displayed at the top of the dialog
  final IconData icon;

  /// Length of the OTP code
  final int otpLength;

  /// Duration for which the OTP is valid
  final Duration otpDuration;

  /// Callback triggered when OTP is submitted
  final Function(String otp) onVerify;

  /// Callback triggered when "Resend" is tapped
  final VoidCallback onResend;

  /// Optional callback for "Learn More" link
  final VoidCallback? onLearnMore;

  /// Enable dark theme
  final bool isDark;

  AccountSetupDialog001Config({
    this.title = "Verify your account",
    this.subtitle = "Enter the OTP sent to your mobile",
    this.highlightedText = "",
    this.changeText = "",
    this.icon = Icons.lock_outline,
    this.otpLength = 6,
    required this.otpDuration,
    required this.onVerify,
    required this.onResend,
    this.onLearnMore,
    this.isDark = false,
  });
}

/// ========================
/// 002: Email OTP Verification Dialog Config
/// ========================
class AccountSetupDialog002Config extends AccountSetupDialogConfig {
  /// Email address to display
  final String email;

  /// Callback when OTP is verified
  final Function(String) onVerify;

  /// Callback when resend is tapped
  final VoidCallback onResend;

  /// Enable dark theme
  final bool isDark;

  /// OTP code length
  final int otpLength;

  /// Dialog title
  final String title;

  /// Dialog subtitle
  final String subtitle;

  /// Primary color (buttons, highlights)
  final Color primaryColor;

  /// Background color
  final Color backgroundColor;

  /// Title text color
  final Color titleColor;

  /// Subtitle text color
  final Color subtitleColor;

  /// Button text color
  final Color buttonTextColor;

  /// Icon displayed at the top
  final IconData icon;

  /// Icon color
  final Color iconColor;

  /// Icon background color
  final Color iconBackgroundColor;

  AccountSetupDialog002Config({
    this.email = "example@email.com",
    this.onVerify = _defaultOnVerify,
    this.onResend = _defaultOnResend,
    this.isDark = false,
    this.otpLength = 4,
    this.title = "Verify your code",
    this.subtitle = "We have sent a code to your email",
    this.primaryColor = const Color(0xFF1A73E8),
    this.backgroundColor = Colors.white,
    this.titleColor = const Color(0xFF333333),
    this.subtitleColor = const Color(0xFF666666),
    this.buttonTextColor = Colors.white,
    this.icon = Icons.verified_user_rounded,
    this.iconColor = const Color(0xFF1976D2),
    this.iconBackgroundColor = const Color(0xFFE8F0FE),
  });

  static void _defaultOnVerify(String otp) {}
  static void _defaultOnResend() {}
}

/// ========================
/// 003: Phone OTP Multi-Stage Dialog Config
/// ========================
class AccountSetupDialog003Config extends AccountSetupDialogConfig {
  /// Brand name displayed in the header
  final String brandName;

  /// Title for phone input stage
  final String title;

  /// Continue button text for phone input
  final String continueButtonText;

  /// Verify button text for OTP stage
  final String verifyButtonText;

  /// Success message after verification
  final String successMessage;

  /// Button text on success screen
  final String dashboardButtonText;

  /// Primary color
  final Color primaryColor;

  /// Secondary color
  final Color secondaryColor;

  /// Enable dark theme
  final bool isDark;

  AccountSetupDialog003Config({
    this.brandName = "Dialog Kit",
    this.title = "Create new account",
    this.continueButtonText = "Continue",
    this.verifyButtonText = "Verify",
    this.successMessage = "Welcome to Dialog Kit",
    this.dashboardButtonText = "Go to dashboard",
    this.primaryColor = const Color(0xFF1A73E8),
    this.secondaryColor = const Color(0xFFE8F0FE),
    this.isDark = false,
  });
}

/// ========================
/// 004: Simple Phone Input Dialog Config
/// ========================
class AccountSetupDialog004Config extends AccountSetupDialogConfig {
  /// Brand name displayed in header
  final String brandName;

  /// Dialog title
  final String title;

  /// Continue button text
  final String continueButtonText;

  /// Primary color
  final Color primaryColor;

  /// Enable dark theme
  final bool isDarkMode;

  /// Callback when continue is pressed
  final VoidCallback? onContinue;

  AccountSetupDialog004Config({
    this.brandName = "Dialog Kit",
    this.title = "Create new account",
    this.continueButtonText = "Continue",
    this.primaryColor = const Color(0xFF1A73E8),
    this.isDarkMode = false,
    this.onContinue,
  });
}

/// ========================
/// 005: Success Dialog Config
/// ========================
class AccountSetupDialog005Config extends AccountSetupDialogConfig {
  /// Continue button text
  final String continueButtonText;

  /// Primary color for button
  final Color primaryColor;

  /// Enable dark theme
  final bool isDark;

  /// Success message text
  final String successMessage;

  /// Callback when continue is pressed
  final VoidCallback? onContinue;

  AccountSetupDialog005Config({
    this.continueButtonText = "Continue",
    this.primaryColor = const Color(0xFF1A73E8),
    this.isDark = false,
    this.successMessage = "Successful",
    this.onContinue,
  });
}
