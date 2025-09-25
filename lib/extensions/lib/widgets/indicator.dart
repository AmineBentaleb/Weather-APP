part of "../extensions.dart";

enum IndicatorDirection { horizontal, vertical }

class Indicator extends StatelessWidget {

  const Indicator({
    Key? key,
    this.width,
    this.thickness,
    this.color,
    this.cornersRadius,
    this.orientation,
    this.marginVertical,
    this.marginHorizontal,
  }) : super(key: key);

  final double? width;
  final double? thickness;
  final Color? color;
  final double? cornersRadius;
  final double? marginVertical;
  final double? marginHorizontal;
  final IndicatorDirection? orientation;

  @override
  Widget build(BuildContext context) => Transform.rotate(
      angle: (orientation != null && orientation == IndicatorDirection.vertical)
          ? math.pi / 2
          : 0,
      child: Container(
        width: width ?? MediaQuery.of(context).size.width * .1,
        margin: EdgeInsets.symmetric(
          vertical: marginVertical ?? 10,
          horizontal: marginHorizontal ?? 0,
        ),
        height: thickness ?? 4,
        decoration: BoxDecoration(
          color: color ?? Colors.black,
          borderRadius: BorderRadius.all(
            Radius.circular(
              cornersRadius ?? 4,
            ),
          ),
        ),
      ),
    );
}
