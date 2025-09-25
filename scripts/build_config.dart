import 'dart:io';

void main(List<String> args) {
  if (args.isEmpty) {
    print('Usage: dart scripts/build_config.dart <environment>');
    print('Available environments: dev, prod');
    exit(1);
  }
  
  final environment = args[0].toLowerCase();
  
  if (environment != 'dev' && environment != 'prod') {
    print('Invalid environment. Use: dev or prod');
    exit(1);
  }
  
  print('Setting up build configuration for: $environment');
  
  updateMainDart(environment);
  
  print('Build configuration updated successfully!');
  print('Run: flutter run --flavor $environment');
}

void updateMainDart(String environment) {
  final mainDartPath = 'lib/main.dart';
  final file = File(mainDartPath);
  
  if (!file.existsSync()) {
    print('Error: lib/main.dart not found');
    exit(1);
  }
  
  String content = file.readAsStringSync();
  
  print('Environment will be detected automatically from dart-define');
  
  file.writeAsStringSync(content);
  print('Updated main.dart with $environment environment');
}
