part of "../extensions.dart";

extension SliverWidgetExtensions on Widget {
  Widget toSliver() => SliverToBoxAdapter(
        child: this,
      );

  Widget sliverPaddingAll(double? value) => SliverPadding(
        padding: EdgeInsets.all(value ?? 0),
        sliver: this,
      );

  Widget sliverPaddingOnly({
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) =>
      SliverPadding(
        padding: EdgeInsets.only(
          top: top ?? 0,
          bottom: bottom ?? 0,
          left: left ?? 0,
          right: right ?? 0,
        ),
        sliver: this,
      );

  Widget sliverPaddingSymmetric({double? horizontal, double? vertical}) =>
      SliverPadding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal ?? 0,
          vertical: vertical ?? 0,
        ),
        sliver: this,
      );
}
