part of "../extensions.dart";

class NativeModalBottomSheet extends StatelessWidget {
  const NativeModalBottomSheet({
    required this.builder,
    Key? key,
    this.iOSOnClosing,
    this.iOSActions,
    this.iOSTitle,
    this.iOSCancelButton,
    this.iOSActionScrollController,
    this.iOSContentScrollController,
    this.androidShape,
    this.androidElevation,
    this.androidClipBehavior,
    this.androidBackgroundColor,
    this.androidAnimationController,
    this.androidConstraints,
    this.androidOnDragStart,
    this.androidOnDragEnd,
    this.androidEnableDrag = true,
  }) : super(key: key);

  final void Function()? iOSOnClosing;
  final List<Widget>? iOSActions;
  final Widget? iOSTitle;
  final Widget Function(BuildContext) builder;
  final Widget? iOSCancelButton;
  final ScrollController? iOSActionScrollController;
  final ScrollController? iOSContentScrollController;
  final double? androidElevation;
  final Clip? androidClipBehavior;
  final Color? androidBackgroundColor;
  final ShapeBorder? androidShape;
  final bool androidEnableDrag;
  final BoxConstraints? androidConstraints;
  final AnimationController? androidAnimationController;
  final void Function(DragEndDetails, {required bool isClosing})?
      androidOnDragEnd;
  final void Function(DragStartDetails)? androidOnDragStart;

  @override
  Widget build(BuildContext context) => PlatformWidget(
        key: key,
        android: BottomSheet(
          onClosing: iOSOnClosing ?? () {},
          builder: builder,
          elevation: androidElevation,
          clipBehavior: androidClipBehavior,
          backgroundColor: androidBackgroundColor,
          shape: androidShape,
          enableDrag: androidEnableDrag,
          constraints: androidConstraints,
          animationController: androidAnimationController,
          onDragEnd: androidOnDragEnd,
          onDragStart: androidOnDragStart,
        ),
        iOS: CupertinoActionSheet(
          actions: iOSActions,
          title: iOSTitle,
          message: builder.call(context),
          cancelButton: iOSCancelButton,
          actionScrollController: iOSActionScrollController,
          messageScrollController: iOSContentScrollController,
        ),
      );
}
