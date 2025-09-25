part of "../extensions.dart";

Widget conditionWidget({
  required bool condition,
  required Widget onTrue,
  required Widget onFalse,
}) {
  if (condition) {
    return onTrue;
  } else {
    return onFalse;
  }
}

Widget singleConditionWidget({
  required bool condition,
  required Widget widget,
}) {
  if (condition) {
    return widget;
  } else {
    return const SizedBox();
  }
}

T condition<T>({
  required bool condition,
  required T onTrue,
  required T onFalse,
}) {
  if (condition) {
    return onTrue;
  } else {
    return onFalse;
  }
}
