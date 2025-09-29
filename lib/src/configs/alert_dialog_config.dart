import 'package:flutter/material.dart';

/// Base class for alert dialog configs
abstract class AlertDialogConfig {}

/// Configuration for `AlertDialog001` (Confirmation / Yes-No dialog)
class AlertDialog001Config extends AlertDialogConfig {
  /// The main title of the dialog
  final String title;

  /// The descriptive subtitle text
  final String subtitle;

  /// Text for the confirm button
  final String confirmText;

  /// Text for the cancel button
  final String cancelText;

  /// Whether the dialog should use dark mode
  final bool isDark;

  /// Callback triggered when the confirm button is pressed
  final VoidCallback onConfirm;

  /// Callback triggered when the cancel button is pressed
  final VoidCallback onCancel;

  /// Callback triggered when the close icon is tapped
  final VoidCallback? onClose;

  AlertDialog001Config({
    this.title = "Are you sure?",
    this.subtitle = "Do you really want to perform this action?",
    this.confirmText = "Yes, Confirm",
    this.cancelText = "No, Cancel",
    this.isDark = false,
    required this.onConfirm,
    required this.onCancel,
    this.onClose,
  });
}

/// Configuration for `AlertDialog002` (Newsletter subscription dialog)
class AlertDialog002Config extends AlertDialogConfig {
  /// The main title of the dialog
  final String title;

  /// The descriptive subtitle text
  final String subtitle;

  /// Text for the subscribe button
  final String subscribeText;

  /// Whether the dialog should use dark mode
  final bool isDark;

  /// Callback triggered when the subscribe button is pressed
  final void Function(String value) onSubscribe;

  /// Callback triggered when the close icon is tapped
  final VoidCallback? onClose;

  AlertDialog002Config({
    this.title = "Subscribe to our Newsletter",
    this.subtitle = "Join thousands getting emails in their inbox.",
    this.subscribeText = "Subscribe Now",
    this.isDark = false,
    required this.onSubscribe,
    this.onClose,
  });
}
