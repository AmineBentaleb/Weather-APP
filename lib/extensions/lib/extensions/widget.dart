part of "../extensions.dart";

extension WidgetExtensions on Widget {
  Widget expandIf({required bool condition, int? flex}) {
    if (condition) {
      return Expanded(
        flex: flex ?? 1,
        child: this,
      );
    } else {
      return this;
    }
  }

  Widget expand({int? flex}) => Expanded(
        flex: flex ?? 1,
        child: this,
      );

  Widget paddingAll(double? value) => Padding(
        padding: EdgeInsets.all(value ?? 0),
        child: this,
      );

  Widget flex({int? flex}) => Flexible(
        flex: flex ?? 1,
        child: this,
      );

  Widget paddingOnly({
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) =>
      Padding(
        padding: EdgeInsets.only(
          top: top ?? 0,
          bottom: bottom ?? 0,
          left: left ?? 0,
          right: right ?? 0,
        ),
        child: this,
      );

  Widget paddingSymmetric({double? horizontal, double? vertical}) => Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal ?? 0,
          vertical: vertical ?? 0,
        ),
        child: this,
      );

  Widget align({required Alignment alignment}) => Align(
        alignment: alignment,
        child: this,
      );

  Widget center() => Center(
        child: this,
      );
}
