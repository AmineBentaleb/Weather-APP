part of "../extensions.dart";

class NativeAlertDialog extends StatelessWidget {
  const NativeAlertDialog({
    Key? key,
    this.androidActions,
    this.iOSActions,
    this.iconAndroid,
    this.content,
    this.title,
    this.style,
  }) : super(key: key);

  final List<CupertinoDialogAction>? iOSActions;
  final List<Widget>? androidActions;
  final Widget? title;
  final Widget? content;
  final Widget? iconAndroid;
  final NativeAlertDialogStyle? style;

  @override
  Widget build(BuildContext context) => PlatformWidget(
        key: key,
        android: AlertDialog(
          title: title,
          content: content,
          icon: iconAndroid,
          actions: androidActions,
          titleTextStyle: style?.android.titleTextStyle,
          titlePadding: style?.android.titlePadding,
          shape: style?.android.shape,
          alignment: style?.android.alignment,
          backgroundColor: style?.android.backgroundColor,
          semanticLabel: style?.android.semanticLabel,
          clipBehavior: style?.android.clipBehavior ?? Clip.none,
          elevation: style?.android.elevation,
          scrollable: style?.android.scrollable ?? false,
          insetPadding: style?.android.insetPadding ??
              const EdgeInsets.symmetric(horizontal: 40.0, vertical: 24.0),
          actionsAlignment: style?.android.actionsAlignment,
          contentTextStyle: style?.android.contentTextStyle,
          contentPadding: style?.android.contentPadding ??
              const EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 24.0),
          buttonPadding: style?.android.buttonPadding,
          actionsPadding: style?.android.actionsPadding ?? EdgeInsets.zero,
          actionsOverflowDirection: style?.android.actionsOverflowDirection,
          actionsOverflowButtonSpacing:
              style?.android.actionsOverflowButtonSpacing,
          actionsOverflowAlignment: style?.android.actionsOverflowAlignment,
        ),
        iOS: CupertinoAlertDialog(
          title: title,
          content: content,
          actions: iOSActions ?? List<Widget>.empty(),
          actionScrollController: style?.iOS.actionScrollController,
          insetAnimationCurve:
              style?.iOS.insetAnimationCurve ?? Curves.decelerate,
          scrollController: style?.iOS.scrollController,
          insetAnimationDuration: style?.iOS.insetAnimationDuration ??
              const Duration(milliseconds: 100),
        ),
      );
}

class NativeAlertDialogStyle {
  NativeAlertDialogStyle(this.iOS, this.android);

  final NativeIOSDialogStyle iOS;
  final NativeAndroidDialogStyle android;
}

class NativeIOSDialogStyle {
  NativeIOSDialogStyle({
    this.actionScrollController,
    this.insetAnimationCurve = Curves.decelerate,
    this.insetAnimationDuration = const Duration(milliseconds: 100),
    this.scrollController,
  });

  final ScrollController? actionScrollController;
  final Curve insetAnimationCurve;
  final Duration insetAnimationDuration;
  final ScrollController? scrollController;
}

class NativeAndroidDialogStyle {
  NativeAndroidDialogStyle({
    this.titleTextStyle,
    this.titlePadding,
    this.shape,
    this.alignment,
    this.backgroundColor,
    this.clipBehavior = Clip.none,
    this.semanticLabel,
    this.elevation,
    this.scrollable,
    this.insetPadding,
    this.actionsAlignment,
    this.contentTextStyle,
    this.buttonPadding,
    this.actionsOverflowAlignment,
    this.actionsOverflowDirection,
    this.actionsOverflowButtonSpacing,
    this.actionsPadding = EdgeInsets.zero,
    this.contentPadding = const EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 24.0),
  });

  final TextStyle? titleTextStyle;
  final EdgeInsetsGeometry? titlePadding;
  final ShapeBorder? shape;
  final AlignmentGeometry? alignment;
  final Color? backgroundColor;
  final String? semanticLabel;
  final Clip clipBehavior;
  final double? elevation;
  final bool? scrollable;
  final EdgeInsets? insetPadding;
  final MainAxisAlignment? actionsAlignment;
  final TextStyle? contentTextStyle;
  final EdgeInsetsGeometry contentPadding;
  final EdgeInsetsGeometry? buttonPadding;
  final EdgeInsetsGeometry actionsPadding;
  final VerticalDirection? actionsOverflowDirection;
  final double? actionsOverflowButtonSpacing;
  final OverflowBarAlignment? actionsOverflowAlignment;
}
