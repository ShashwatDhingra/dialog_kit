import 'package:dialog_kit/src/configs/account_setup_dialog_config.dart';
import 'package:flutter/material.dart';
import '../dialogs/account_setup_dialogs/account_setup_dialogs.dart';

/// Enum to identify the type of account setup dialog
enum AccountSetupDialogType {
  /// OTP / account verification dialog
  DK001,

  /// Email OTP verification dialog
  DK002,

  /// Multi-stage phone OTP verification dialog
  DK003,

  /// Simple phone input dialog
  DK004,

  /// Success dialog
  DK005,
}

/// Centralized service to show account setup dialogs
class AccountSetupDialogService {
  /// Shows a specific account setup dialog based on [dialogType].
  /// Uses [config] to pass all customization parameters.
  static Future<void> show({
    required BuildContext context,
    required AccountSetupDialogType dialogType,
    required AccountSetupDialogConfig config,
    bool barrierDismissible = true,
  }) async {
    switch (dialogType) {
      case AccountSetupDialogType.DK001:
        final c = config as AccountSetupDialog001Config;
        await showDialog(
          barrierDismissible: barrierDismissible,
          context: context,
          builder: (context) => AccountSetupDialog001(
            title: c.title,
            subtitle: c.subtitle,
            highlightedText: c.highlightedText,
            changeText: c.changeText,
            icon: c.icon,
            otpLength: c.otpLength,
            otpDuration: c.otpDuration,
            onVerify: c.onVerify,
            onResend: c.onResend,
            onLearnMore: c.onLearnMore,
            isDark: c.isDark,
          ),
        );
        break;

      case AccountSetupDialogType.DK002:
        final c = config as AccountSetupDialog002Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => AccountSetupDialog002(
            email: c.email,
            title: c.title,
            subtitle: c.subtitle,
            otpLength: c.otpLength,
            primaryColor: c.primaryColor,
            backgroundColor: c.backgroundColor,
            titleColor: c.titleColor,
            subtitleColor: c.subtitleColor,
            buttonTextColor: c.buttonTextColor,
            icon: c.icon,
            iconColor: c.iconColor,
            iconBackgroundColor: c.iconBackgroundColor,
            isDark: c.isDark,
            onVerify: c.onVerify,
            onResend: c.onResend,
          ),
        );
        break;

      case AccountSetupDialogType.DK003:
        final c = config as AccountSetupDialog003Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => AccountSetupDialog003(
            brandName: c.brandName,
            title: c.title,
            continueButtonText: c.continueButtonText,
            verifyButtonText: c.verifyButtonText,
            successMessage: c.successMessage,
            dashboardButtonText: c.dashboardButtonText,
            primaryColor: c.primaryColor,
            secondaryColor: c.secondaryColor,
            isDark: c.isDark,
          ),
        );
        break;

      case AccountSetupDialogType.DK004:
        final c = config as AccountSetupDialog004Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => AccountSetupDialg004(
            brandName: c.brandName,
            title: c.title,
            continueButtonText: c.continueButtonText,
            primaryColor: c.primaryColor,
            isDarkMode: c.isDarkMode,
            onContinue: c.onContinue ?? () {},
          ),
        );
        break;

      case AccountSetupDialogType.DK005:
        final c = config as AccountSetupDialog005Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => AccountSetupDialog005(
            continueButtonText: c.continueButtonText,
            primaryColor: c.primaryColor,
            successMessage: c.successMessage,
            isDark: c.isDark,
            onContinue: c.onContinue,
          ),
        );
        break;
    }
  }
}
