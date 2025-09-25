part of "../extensions.dart";

Future<void> delay({
  int? seconds,
  int? millis,
}) =>
    Future<void>.delayed(
      Duration(
        seconds: seconds ?? 0,
        milliseconds: millis ?? 0,
      ),
    );

Future<void> delayDuration({
  Duration duration = const Duration(seconds: 2),
}) =>
    Future<void>.delayed(duration);
