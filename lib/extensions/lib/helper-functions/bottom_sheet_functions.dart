part of "../extensions.dart";

Future<T?> showNativeModalBottomSheet<T>({
  required BuildContext context,
  required NativeModalBottomSheet Function(BuildContext context) builder,
  ShapeBorder? shape,
  BoxConstraints? constraints,
  double? elevation,
  Color? backgroundColor,
  Color? barrierColor,
  RouteSettings? routeSettings,
  Clip? clipBehavior,
  ImageFilter? iosFilter,
  Offset? anchorPoint,
  bool useIOSRootNavigator = true,
  bool useAndroidRootNavigator = false,
  bool isDismissible = true,
  bool enableDrag = true,
  bool isScrollControlled = false,
  bool iosBarrierDismissible = true,
  bool iosSemanticsDismissible = true,
  AnimationController? transitionAnimationController,
}) async {
  if (Platform.isIOS) {
    return showCupertinoModalPopup<T>(
      context: context,
      useRootNavigator: useIOSRootNavigator,
      anchorPoint: anchorPoint,
      barrierColor: barrierColor ?? kCupertinoModalBarrierColor,
      routeSettings: routeSettings,
      filter: iosFilter,
      barrierDismissible: iosBarrierDismissible,
      semanticsDismissible: iosSemanticsDismissible,
      builder: builder,
    );
  } else {
    return showModalBottomSheet<T>(
      shape: shape,
      builder: builder,
      context: context,
      elevation: elevation,
      enableDrag: enableDrag,
      anchorPoint: anchorPoint,
      constraints: constraints,
      barrierColor: barrierColor,
      clipBehavior: clipBehavior,
      routeSettings: routeSettings,
      isDismissible: isDismissible,
      backgroundColor: backgroundColor,
      useRootNavigator: useAndroidRootNavigator,
      isScrollControlled: isScrollControlled,
      transitionAnimationController: transitionAnimationController,
    );
  }
}
