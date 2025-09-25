part of "../extensions.dart";

class PlatformWidget extends StatelessWidget {

  const PlatformWidget({
    required this.android,
    required this.iOS,
    Key? key,
    this.windows,
    this.linux,
    this.macOS,
    this.web,
  }) : super(key: key);

  final Widget android;
  final Widget iOS;
  final Widget? macOS;
  final Widget? windows;
  final Widget? web;
  final Widget? linux;

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return iOS;
    } else if (Platform.isAndroid) {
      return android;
    } else if (Platform.isMacOS && macOS.isNotNull) {
      return macOS!;
    } else if (Platform.isWindows && windows.isNotNull) {
      return windows!;
    } else if (Platform.isLinux && linux.isNotNull) {
      return linux!;
    } else {
      return android;
    }
  }
}
