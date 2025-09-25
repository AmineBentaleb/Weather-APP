import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:theodo_weather/core/config/environment.dart';

void setupCoreFeature(GetIt getIt) {
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio(BaseOptions(
      baseUrl: Environment.flavor.baseUrl,
      connectTimeout: Environment.flavor.connectTimeout,
      receiveTimeout: Environment.flavor.receiveTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));
    
    _setupInterceptors(dio);
    return dio;
  });
}
void _setupInterceptors(Dio dio) {
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        if (Environment.flavor.enableLogging) {
          debugPrint('REQUEST[${options.method}] => PATH: ${options.path}');
          debugPrint('Headers: ${options.headers}');
          if (options.data != null) {
            debugPrint('Data: ${options.data}');
          }
        }
        handler.next(options);
      },
      onResponse: (response, handler) {
        if (Environment.flavor.enableLogging) {
          debugPrint('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
          debugPrint('Data: ${response.data}');
        }
        handler.next(response);
      },
      onError: (error, handler) {
        if (Environment.flavor.enableLogging) {
          debugPrint('ERROR[${error.response?.statusCode}] => PATH: ${error.requestOptions.path}');
          debugPrint('Message: ${error.message}');
          if (error.response?.data != null) {
            debugPrint('Error Data: ${error.response?.data}');
          }
        }
        handler.next(error);
      },
    ),
  );
}
