part of "../extensions.dart";

extension StatelessScreenSize on StatelessWidget {
  Size screenSize(BuildContext context) => MediaQuery.of(context).size;

  void showSnackBar({
    required BuildContext context,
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

extension ContextExtensions on BuildContext {
  Size get screenSize => MediaQuery.of(this).size;
}
