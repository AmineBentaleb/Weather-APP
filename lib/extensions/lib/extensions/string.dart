part of "../extensions.dart";

extension StringExtensions on String? {
  bool get isNullOrEmpty => this?.isEmpty ?? true;
}

extension StringExtesionsNonNullable on String {
  String? get valueOrNullIfEmpty => isEmpty ? null : this;
}

extension StringExtension on String {
  String capFirst() {
    if (isEmpty) {
      return this;
    }
    return this[0].toUpperCase() + substring(1);
  }
  
  bool get validEmail {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }
  
  bool get containsNumber {
    final numberRegex = RegExp(r'[0-9]');
    return numberRegex.hasMatch(this);
  }
}
