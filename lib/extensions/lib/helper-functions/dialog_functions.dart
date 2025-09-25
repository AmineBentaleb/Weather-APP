part of "../extensions.dart";

Future<T?> showNativeAlertDialog<T>({
  required BuildContext context,
  required NativeAlertDialog Function(BuildContext) builder,
  Offset? anchorPoint,
  RouteSettings? routeSettings,
  String? barrierLabel,
  bool useRootNavigator = true,
  bool iosBarrierDismissible = false,
  bool useAndroidSafeArea = true,
  bool androidBarrierDismissible = true,
  Color? androidBarrierColor,
}) async {
  if (Platform.isIOS) {
    return showCupertinoDialog<T>(
      context: context,
      builder: builder,
      anchorPoint: anchorPoint,
      barrierDismissible: iosBarrierDismissible,
      barrierLabel: barrierLabel,
      routeSettings: routeSettings,
      useRootNavigator: useRootNavigator,
    );
  } else {
    return showDialog<T>(
      context: context,
      builder: builder,
      anchorPoint: anchorPoint,
      useRootNavigator: useRootNavigator,
      routeSettings: routeSettings,
      barrierLabel: barrierLabel,
      barrierDismissible: androidBarrierDismissible,
      barrierColor: androidBarrierColor,
      useSafeArea: useAndroidSafeArea,
    );
  }
}
