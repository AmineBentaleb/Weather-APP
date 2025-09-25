part of "../extensions.dart";

class HorizontalSpace extends StatelessWidget {
  const HorizontalSpace(this.value, {super.key});

  final double value;

  @override
  Widget build(BuildContext context) => SizedBox(width: value);
}

class VerticalSpace extends StatelessWidget {
  const VerticalSpace(this.value, {super.key});

  final double value;

  @override
  Widget build(BuildContext context) => SizedBox(height: value);
}

class SliverHorizontalSpace extends StatelessWidget {
  const SliverHorizontalSpace(this.value, {super.key});

  final double value;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
        child: SizedBox(width: value),
      );
}

class SliverVerticalSpace extends StatelessWidget {
  const SliverVerticalSpace(this.value, {super.key});

  final double value;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
        child: SizedBox(height: value),
      );
}
