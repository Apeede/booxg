import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  /// Get screen size
  Size get screenSize => MediaQuery.of(this).size;

  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Get padding
  EdgeInsets get padding => MediaQuery.of(this).padding;
  EdgeInsets get viewInsets => MediaQuery.of(this).viewInsets;

  /// Check if landscape
  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;

  /// Check if portrait
  bool get isPortrait =>
      MediaQuery.of(this).orientation == Orientation.portrait;

  /// Get device pixel ratio
  double get devicePixelRatio => MediaQuery.of(this).devicePixelRatio;

  /// Check if keyboard is visible
  bool get isKeyboardVisible => viewInsets.bottom > 0;

  /// Get theme
  ThemeData get theme => Theme.of(this);

  /// Get text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Navigate to
  void push(String route) => Navigator.of(this).pushNamed(route);

  /// Navigate and remove until
  void pushReplacementNamed(String route) =>
      Navigator.of(this).pushReplacementNamed(route);

  /// Pop
  void pop<T extends Object?>([T? result]) => Navigator.of(this).pop(result);

  /// Check if can pop
  bool canPop() => Navigator.of(this).canPop();

  /// Show snackbar
  void showSnackBar(
    String message, {
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(content: Text(message), action: action, duration: duration),
    );
  }

  /// Show error snackbar
  void showErrorSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(this).colorScheme.error,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  /// Show dialog
  Future<T?> showAppDialog<T>({
    required String title,
    required String content,
    String? positiveButtonText,
    String? negativeButtonText,
  }) {
    return showDialog<T>(
      context: this,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          if (negativeButtonText != null)
            TextButton(
              onPressed: () => context.pop(),
              child: Text(negativeButtonText),
            ),
          if (positiveButtonText != null)
            TextButton(
              onPressed: () => context.pop(true),
              child: Text(positiveButtonText),
            ),
        ],
      ),
    );
  }
}
