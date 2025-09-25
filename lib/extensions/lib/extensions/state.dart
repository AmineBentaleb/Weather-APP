part of "../extensions.dart";

extension StateScreenSize on State {
  Size get screenSize => MediaQuery.of(context).size;

  void showSnackBar({
    required Text content,
    Duration? duration,
    Color? backgroundColor,
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: content,
        backgroundColor: backgroundColor,
        action: action,
        duration: duration ?? const Duration(seconds: 4),
      ),
    );
  }
}
