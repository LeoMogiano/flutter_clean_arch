import 'dart:developer' as dev;

import 'package:dio/dio.dart';
import 'package:my_app/app/app_config.dart';
import 'package:my_app/core/network/error/api_error_handler.dart';
import 'package:my_app/core/network/interceptors/global_interceptor.dart';

class ApiClient {
  ApiClient({
    Dio? dio,
    String? baseUrl,
    Map<String, String>? defaultHeaders,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    List<Interceptor>? interceptors,
  }) : dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl ?? AppConfig.apiBaseUrl,
               headers: defaultHeaders,
               connectTimeout: connectTimeout ?? const Duration(seconds: 10),
               receiveTimeout: receiveTimeout ?? const Duration(seconds: 10),
             ),
           ) {
    if (defaultHeaders?.isNotEmpty ?? false) {
      this.dio.options.headers.addAll(defaultHeaders!);
    }
    if (connectTimeout != null) {
      this.dio.options.connectTimeout = connectTimeout;
    }
    if (receiveTimeout != null) {
      this.dio.options.receiveTimeout = receiveTimeout;
    }

    for (final interceptor in _globalInterceptors) {
      if (!this.dio.interceptors.any((i) => i.runtimeType == interceptor.runtimeType)) {
        this.dio.interceptors.add(interceptor);
      }
    }

    if (interceptors != null) {
      for (final interceptor in interceptors) {
        if (!this.dio.interceptors.any((i) => i.runtimeType == interceptor.runtimeType)) {
          this.dio.interceptors.add(interceptor);
        }
      }
    }
  }

  static final List<Interceptor> _globalInterceptors = [
    GlobalInterceptor(),
    FailureInterceptor(),
  ];

  static void addGlobalInterceptor(Interceptor interceptor) {
    if (!_globalInterceptors.any((i) => i.runtimeType == interceptor.runtimeType)) {
      _globalInterceptors.add(interceptor);
    }
  }

  final Dio dio;

  Future<Response<T>> get<T>(
    String path, {
    Map<String, String>? headers,
    Map<String, dynamic>? query,
  }) async {
    try {
      final response = await dio.get<T>(
        path,
        queryParameters: query,
        options: Options(headers: headers),
      );
      return response;
    } on DioException catch (e) {
      throw mapDioErrorToFailure(e);
    }
  }

  Future<Response<T>> post<T>(
    String path, {
    Object? body,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await dio.post<T>(
        path,
        data: body,
        options: Options(headers: headers),
      );
      return response;
    } on DioException catch (e) {
      throw mapDioErrorToFailure(e);
    }
  }

  Future<Response<T>> put<T>(
    String path, {
    Object? body,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await dio.put<T>(
        path,
        data: body,
        options: Options(headers: headers),
      );
      return response;
    } on DioException catch (e) {
      throw mapDioErrorToFailure(e);
    }
  }

  Future<Response<T>> delete<T>(
    String path, {
    Object? body,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await dio.delete<T>(
        path,
        data: body,
        options: Options(headers: headers),
      );
      return response;
    } on DioException catch (e) {
      throw mapDioErrorToFailure(e);
    }
  }
}

class FailureInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final failure = mapDioErrorToFailure(err);
    dev.log('❌ Failure: ${failure.message}', name: 'NETWORK');
    super.onError(err, handler);
  }
}
