part of "../extensions.dart";

class FutureWidget extends StatelessWidget {

  const FutureWidget({
    required this.loading,
    required this.loaded,
    required this.future,
    Key? key,
  }) : super(key: key);

  final Widget loading;
  final Widget Function<T>(AsyncSnapshot<T>) loaded;
  final Future<dynamic> future;

  @override
  Widget build(BuildContext context) => FutureBuilder<dynamic>(
      future: future,
      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        if (snapshot.ready) {
          return loaded<dynamic>(snapshot);
        } else {
          return loading;
        }
      },
    );
}
