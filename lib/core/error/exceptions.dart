/// Base class for all exceptions in the application
abstract class AppException implements Exception {
  final String message;
  
  const AppException({required this.message});
  
  @override
  String toString() => message;
}

/// Server-related exceptions
class ServerException extends AppException {
  const ServerException({required super.message});
}

/// Cache-related exceptions
class CacheException extends AppException {
  const CacheException({required super.message});
}

/// Network-related exceptions
class NetworkException extends AppException {
  const NetworkException({required super.message});
}

/// Data parsing exceptions
class DataParsingException extends AppException {
  const DataParsingException({required super.message});
}

/// General exceptions
class GeneralException extends AppException {
  const GeneralException({required super.message});
}
