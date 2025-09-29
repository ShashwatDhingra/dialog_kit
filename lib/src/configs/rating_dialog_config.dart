import 'package:flutter/material.dart';

abstract class RatingDialogConfig {}

/// Configuration class for `RatingDialog001`.
/// Use this to provide all necessary parameters to the dialog via a service.
class RatingDialog001Config extends RatingDialogConfig {
  /// The main title of the dialog.
  final String title;

  /// The descriptive text that explains the purpose of the dialog.
  final String description;

  /// The text for the "Maybe Later" button.
  final String laterText;

  /// The text for the "Rate Now" button.
  final String rateNowText;

  /// The maximum number of stars the user can select.
  final int maxRating;

  /// The background color for the header section of the dialog.
  final Color? headerColor;

  /// The color of the stars.
  final Color? starColor;

  /// The color of the "Rate Now" button.
  final Color? buttonColor;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// The initial rating to show when the dialog first appears.
  final int initialRating;

  /// A callback triggered when the "Rate Now" button is pressed.
  final void Function(int rating) onRateNow;

  /// A callback triggered when the "Maybe Later" button is pressed.
  final VoidCallback? onLater;

  RatingDialog001Config({
    required this.onRateNow,
    this.title = "Rate Our App",
    this.description =
        "If you enjoy using our app, would you mind rating us on the App Store?",
    this.laterText = "Maybe Later",
    this.rateNowText = "Rate Now",
    this.maxRating = 5,
    this.headerColor,
    this.starColor,
    this.buttonColor,
    this.isDark = false,
    this.initialRating = 3,
    this.onLater,
  }) : assert(
         initialRating >= 0 && initialRating <= maxRating,
         "initialRating must be between 0 and maxRating",
       );
}

/// Configuration class for `RatingDialog002`.
/// Use this to pass all customization options to the dialog via a service.
class RatingDialog002Config extends RatingDialogConfig {
  /// The main title of the dialog.
  final String title;

  /// The descriptive text that provides context for the feedback request.
  final String description;

  /// The text for the submit button.
  final String submitText;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// The color for the text on the submit button.
  final Color buttonTextColor;

  /// The colors for the gradient on the submit button.
  final List<Color> colors;

  /// The callback to be triggered when the close icon is tapped.
  final VoidCallback? onClose;

  /// The callback triggered when the "Submit" button is pressed.
  /// Provides the selected rating and comment text.
  final void Function(int rating, String comment) onSubmit;

  RatingDialog002Config({
    this.title = "How are you feeling?",
    this.description =
        "Your input is valuable in helping us better understand your needs and tailor our service accordingly.",
    this.submitText = "Submit Now",
    this.isDark = false,
    this.buttonTextColor = Colors.white,
    this.colors = const [Colors.blue, Colors.green],
    this.onClose,
    required this.onSubmit,
  });
}

/// Configuration class for `RatingDialog003`.
/// Use this to pass all customization options to the dialog via a service.
class RatingDialog003Config extends RatingDialogConfig {
  /// The main title of the dialog.
  final String title;

  /// The descriptive text that provides context for the rating request.
  final String description;

  /// The text for the submit button.
  final String submitText;

  /// Optional header image path. If null, default icon is used.
  final String imageAsset;

  /// Header Image Size
  final double imageSize;

  /// The initial rating to show when the dialog first appears.
  final int initialRating;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// The color of the stars.
  final Color? starColor;

  /// The background color of the submit button.
  final dynamic buttonColor;

  /// A callback triggered when the "Submit" button is pressed.
  /// Provides the selected rating as an argument.
  final void Function(int rating) onSubmit;

  RatingDialog003Config({
    this.title = "The Rating Dialog",
    this.description =
        "Tap a star to set your rating. Add more description here if you want.",
    this.submitText = "SUBMIT",
    this.initialRating = 3,
    this.isDark = false,
    this.starColor,
    this.buttonColor,
    required this.onSubmit,
    this.imageAsset = 'lib/dk_assets/images/dialog_kit_logo2.png',
    this.imageSize = 60,
  }) : assert(
         initialRating >= 0 && initialRating <= 5,
         "initialRating must be between 0 and 5",
       );
}

/// Configuration class for `RatingDialog004`.
/// Use this to pass all customization options to the dialog via a service.
class RatingDialog004Config extends RatingDialogConfig {
  /// The main title of the dialog.
  final String title;

  /// The descriptive text that provides context for the feedback request.
  final String description;

  /// The text for the "Cancel" button.
  final String cancelText;

  /// The text for the "Submit" button.
  final String submitText;

  /// The list of colors to use for the gradient background.
  final List<Color> gradientColors;

  /// The border radius of the dialog container.
  final double borderRadius;

  /// The initial rating to show when the dialog first appears.
  final int initialRating;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// The color of the stars.
  final Color? starColor;

  /// A callback triggered when the "Submit" button is pressed.
  /// Provides the selected rating and comment text.
  final void Function(int rating, String comment)? onSubmit;

  /// A callback triggered when the "Cancel" button is pressed.
  final VoidCallback? onCancel;

  RatingDialog004Config({
    this.title = "App rating",
    this.description = "Please write your feedback.",
    this.cancelText = "CANCEL",
    this.submitText = "SEND REVIEW",
    this.gradientColors = const [
      Color.fromARGB(255, 54, 164, 255),
      Color.fromARGB(255, 0, 0, 0),
    ],
    this.borderRadius = 16,
    this.initialRating = 3,
    this.isDark = false,
    this.starColor,
    this.onSubmit,
    this.onCancel,
  }) : assert(
         initialRating >= 0 && initialRating <= 5,
         "initialRating must be between 0 and 5",
       );
}

/// Configuration class for `RatingDialog005`.
/// Use this to pass all customization options to the dialog via a service.
class RatingDialog005Config extends RatingDialogConfig {
  /// The title for the initial rating step.
  final String title;

  /// A widget to display at the top of the dialog.
  final dynamic headerWidget;

  /// The title for the low-rating feedback step.
  final String lowRatingTitle;

  /// The description for the low-rating feedback step.
  final String lowRatingDescription;

  /// The title for the high-rating feedback step.
  final String highRatingTitle;

  /// The description for the high-rating feedback step.
  final String highRatingDescription;

  /// The predefined reasons for a low rating.
  final List<String> lowRatingReasons;

  /// The text for the cancel/close button.
  final String cancelText;

  /// The text for the submit button on the low-rating flow.
  final String submitText;

  /// The text for the "Rate Us" button on the high-rating flow.
  final String rateNowText;

  /// The initial rating to pre-select.
  final int initialRating;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// Callback triggered when the "Submit" button is pressed on the low-rating flow.
  final void Function(int rating, String? reason, String comment)
  onLowRatingSubmit;

  /// Callback triggered when the "Rate Us" button is pressed on the high-rating flow.
  final void Function(int rating) onHighRatingSubmit;

  /// Callback triggered when the dialog is canceled or the user exits.
  final VoidCallback? onCancel;

  RatingDialog005Config({
    required this.onLowRatingSubmit,
    required this.onHighRatingSubmit,
    this.title = "Rate your experience with us!",
    this.headerWidget,
    this.lowRatingTitle = "Where can we improve?",
    this.lowRatingDescription = "Please provide your feedback.",
    this.highRatingTitle = "Excellent!",
    this.highRatingDescription =
        "Thanks for loving us!\nSpread the word by rating us on the app store.",
    this.lowRatingReasons = const [
      "App UI",
      "Slow Speed",
      "Customer Care",
      "Bugs",
      "Other",
    ],
    this.cancelText = "CANCEL",
    this.submitText = "SUBMIT",
    this.rateNowText = "RATE US",
    this.initialRating = 0,
    this.isDark = false,
    this.onCancel,
  }) : assert(
         initialRating >= 0 && initialRating <= 5,
         "initialRating must be between 0 and 5",
       );
}

/// Configuration class for `RatingDialog006`.
/// Use this to pass all customization options to the dialog via a service.
class RatingDialog006Config extends RatingDialogConfig {
  /// The title of the dialog.
  final String title;

  /// The subtitle or descriptive text.
  final String subtitle;

  /// The text for the submit button.
  final String buttonText;

  /// The initial rating to pre-select.
  final int initialRating;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// A callback triggered when the "Submit" button is pressed.
  final void Function(int rating)? onSubmit;

  RatingDialog006Config({
    this.title = "Rating",
    this.subtitle = "How was your experience with us?",
    this.buttonText = "SUBMIT",
    this.initialRating = 4,
    this.isDark = false,
    this.onSubmit,
  }) : assert(
         initialRating >= 0 && initialRating <= 5,
         "initialRating must be between 0 and 5",
       );
}
