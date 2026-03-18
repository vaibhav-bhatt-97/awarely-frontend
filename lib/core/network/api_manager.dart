import 'package:dio/dio.dart';

import '../../injection_container.dart';
import '../storage/storage_service.dart';

class ApiManager {
  final Dio _dio;
  late final token;

  ApiManager(this._dio)
  //     : _dio = Dio(
  //   BaseOptions(
  //     baseUrl: baseUrl,
  //     connectTimeout: const Duration(seconds: 30),
  //     receiveTimeout: const Duration(seconds: 30),
  //     sendTimeout: const Duration(seconds: 30),
  //     headers: {
  //       HttpHeaders.contentTypeHeader: 'application/json',
  //       HttpHeaders.acceptHeader: 'application/json',
  //       if (authToken != null)
  //         HttpHeaders.authorizationHeader: 'Bearer $authToken',
  //     },
  //   ),
  // )
  {
    _initializeInterceptors();
  }
  void attachToken(String? token) {
    _dio.options.headers['Authorization'] =
    token != null ? 'Bearer $token' : null;
  }
  /// ----------------------------
  /// INTERCEPTORS
  /// ----------------------------
  void _initializeInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // ✅ Auto-attach JWT token from secure storage
          final token = await sl<SecureStorageService>().getAccessToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException error, handler) {
          return handler.next(error);
        },
      ),
    );
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }

  /// ----------------------------
  /// GET
  /// ----------------------------
  Future<Response> get(
      String path, {
        Map<String, dynamic>? queryParameters,
        Options? options,
      }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// ----------------------------
  /// POST (JSON BODY)
  /// ----------------------------
  Future<Response> post(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
      }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// ----------------------------
  /// POST (RAW STRING PAYLOAD)
  /// ----------------------------
  Future<Response> postRaw(
      String path, {
        required String rawBody,
        String contentType = 'text/plain',
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      final response = await _dio.post(
        path,
        data: rawBody,
        queryParameters: queryParameters,
        options: Options(
          contentType: contentType,
        ),
      );
      return response;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// ----------------------------
  /// PUT
  /// ----------------------------
  Future<Response> put(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return response;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// ----------------------------
  /// PATCH
  /// ----------------------------
  Future<Response> patch(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      final response = await _dio.patch(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return response;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// ----------------------------
  /// DELETE
  /// ----------------------------
  Future<Response> delete(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return response;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// ----------------------------
  /// ERROR HANDLER
  /// ----------------------------
  Exception _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return Exception('Connection timeout');

      case DioExceptionType.sendTimeout:
        return Exception('Send timeout');

      case DioExceptionType.receiveTimeout:
        return Exception('Receive timeout');

      case DioExceptionType.badResponse:
        return Exception(
          error.response?.data['message'] ??
              'Server error (${error.response?.statusCode})',
        );

      case DioExceptionType.cancel:
        return Exception('Request cancelled');

      case DioExceptionType.unknown:
      default:
        return Exception('Unexpected error occurred');
    }
  }
}
