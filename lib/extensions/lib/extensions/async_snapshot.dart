part of "../extensions.dart";

extension AsyncSnapshotExtensions on AsyncSnapshot<Object?> {
  bool get ready => hasData && connectionState == ConnectionState.done;

  bool get connectionDone => connectionState == ConnectionState.done;

  bool get loading => connectionState != ConnectionState.done && !hasData;
}
