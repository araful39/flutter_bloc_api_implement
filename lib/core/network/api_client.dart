import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../constants/api_endpoints.dart';
import '../storage/local_storage.dart';
import 'api_execption.dart';

class ApiClient {
  late final Dio dio;
  final LocalStorage localStorage;

  ApiClient({required this.localStorage}) {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await localStorage.getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          
          if (kDebugMode) {
            log('REQUEST[${options.method}] => PATH: ${options.path}');
            log('Headers: ${options.headers}');
            log('Data: ${options.data}');
          }
          
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            log('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
            log('Data: ${response.data}');
          }
          return handler.next(response);
        },
        onError: (e, handler) async {
          if (kDebugMode) {
            log('ERROR[${e.response?.statusCode}] => PATH: ${e.requestOptions.path}');
            log('Message: ${e.message}');
          }

          if (e.response?.statusCode == 401) {
            await localStorage.clearToken();
            // You might want to trigger a logout event here
          }
          
          // Wrap the error in ApiException
          final apiException = ApiException.fromDioError(e);
          return handler.next(DioException(
            requestOptions: e.requestOptions,
            response: e.response,
            type: e.type,
            error: apiException,
            message: apiException.message,
          ));
        },
      ),
    );
  }
}