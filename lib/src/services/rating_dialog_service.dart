import 'package:dialog_kit/src/configs/rating_dialog_config.dart';
import 'package:flutter/material.dart';

import '../dialogs/rating_dialogs/rating_dialogs.dart';

/// Enum to identify the specific rating dialog style to be displayed.
enum RatingDialogType {
  /// A simple star-based rating dialog with "Rate Now" and "Maybe Later" buttons.
  DK001,

  /// A mood-based rating dialog with a comment box and gradient submit button.
  DK002,

  /// A classic star-rating dialog with a customizable header widget.
  DK003,

  /// A gradient-background rating dialog with a comment box.
  DK004,

  /// A multi-step rating dialog with conditional flows based on user rating.
  DK005,

  /// A sliding star rating dialog with dynamic messages and animations.
  DK006,
}

/// A centralized service class for displaying rating dialogs.
///
/// This service provides a consistent API for showing any of the six dialog
/// types, abstracting away the differences between each style and configuration.
class RatingDialogService {
  /// Displays a specific rating dialog based on the provided [dialogType].
  ///
  /// The method requires a [BuildContext] to know where to display the dialog
  /// in the widget tree. It also requires a [RatingDialogConfig] which
  /// provides all customization options for the chosen dialog type.
  static Future<void> show({
    required BuildContext context,
    required RatingDialogType dialogType,
    required RatingDialogConfig config,
    bool barrierDismissible = true,
  }) async {
    switch (dialogType) {
      case RatingDialogType.DK001:
        final c = config as RatingDialog001Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => RatingDialog001(
            title: c.title,
            description: c.description,
            laterText: c.laterText,
            rateNowText: c.rateNowText,
            maxRating: c.maxRating,
            headerColor: c.headerColor,
            starColor: c.starColor,
            buttonColor: c.buttonColor,
            isDark: c.isDark,
            initialRating: c.initialRating,
            onRateNow: c.onRateNow,
            onLater: c.onLater,
          ),
        );
        break;

      case RatingDialogType.DK002:
        final c = config as RatingDialog002Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => RatingDialog002(
            title: c.title,
            description: c.description,
            submitText: c.submitText,
            isDark: c.isDark,
            buttonTextColor: c.buttonTextColor,
            colors: c.colors,
            onClose: c.onClose,
            onSubmit: c.onSubmit,
          ),
        );
        break;

      case RatingDialogType.DK003:
        final c = config as RatingDialog003Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => RatingDialog003(
            title: c.title,
            description: c.description,
            submitText: c.submitText,
            initialRating: c.initialRating,
            isDark: c.isDark,
            starColor: c.starColor,
            buttonColor: c.buttonColor,
            onSubmit: c.onSubmit,
            imageAsset: c.imageAsset,
            imageSize: c.imageSize,
          ),
        );
        break;

      case RatingDialogType.DK004:
        final c = config as RatingDialog004Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => RatingDialog004(
            title: c.title,
            description: c.description,
            cancelText: c.cancelText,
            submitText: c.submitText,
            gradientColors: c.gradientColors,
            borderRadius: c.borderRadius,
            initialRating: c.initialRating,
            isDark: c.isDark,
            starColor: c.starColor,
            onSubmit: c.onSubmit,
            onCancel: c.onCancel,
          ),
        );
        break;

      case RatingDialogType.DK005:
        final c = config as RatingDialog005Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => RatingDialog005(
            title: c.title,
            headerWidget: c.headerWidget,
            lowRatingTitle: c.lowRatingTitle,
            lowRatingDescription: c.lowRatingDescription,
            highRatingTitle: c.highRatingTitle,
            highRatingDescription: c.highRatingDescription,
            lowRatingReasons: c.lowRatingReasons,
            cancelText: c.cancelText,
            submitText: c.submitText,
            rateNowText: c.rateNowText,
            initialRating: c.initialRating,
            isDark: c.isDark,
            onLowRatingSubmit: c.onLowRatingSubmit,
            onHighRatingSubmit: c.onHighRatingSubmit,
            onCancel: c.onCancel,
          ),
        );
        break;

      case RatingDialogType.DK006:
        final c = config as RatingDialog006Config;
        await showDialog(
          context: context,
          barrierDismissible: barrierDismissible,
          builder: (context) => RatingDialog006(
            title: c.title,
            subtitle: c.subtitle,
            buttonText: c.buttonText,
            initialRating: c.initialRating,
            isDark: c.isDark,
            onSubmit: c.onSubmit,
          ),
        );
        break;
    }
  }
}
