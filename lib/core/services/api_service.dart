import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:fake_store_api/core/constants/api_endpoints.dart';
import 'package:fake_store_api/presentation/bindings/login/login_binding.dart';
import 'package:fake_store_api/presentation/pages/auth/login/login_view.dart';
import 'package:get/get.dart' hide Response;

import '../constants/api_constants.dart';
import '../constants/storage_keys.dart';
import '../services/shared_pref_service.dart';

class ApiService {
  late final Dio dio;

  bool _isRefreshing = false;
  final List<RequestOptions> _retryQueue = [];

  ApiService() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.acceptHeader: 'application/json',
        },
      ),
    );

    _addInterceptors();
  }

  // ─────────────────────────────────────────────────────
  // INTERCEPTORS
  // ─────────────────────────────────────────────────────

  void _addInterceptors() {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await SharedPref.getToken(StorageKeys.accessToken);

          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          log("➡️ [${options.method}] ${options.uri}");

          log(options.headers.toString());

          handler.next(options);
        },

        onResponse: (response, handler) {
          log("✅ [${response.statusCode}] ${response.requestOptions.uri}");

          log("response ${response.data}");

          handler.next(response);
        },

        onError: (DioException e, handler) async {
          final statusCode = e.response?.statusCode;
          log("❌ [$statusCode] ${e.requestOptions.uri}");

          log("response ${e.response?.data}");
          log("response ${e.message}");

          // ───── 401 → ACCESS TOKEN EXPIRED ─────
          if (statusCode == 401) {
            final requestOptions = e.requestOptions;

            // Prevent infinite loop
            if (requestOptions.extra['retried'] == true) {
              return handler.reject(e);
            }

            // Queue requests while refreshing
            if (_isRefreshing) {
              _retryQueue.add(requestOptions);
              return;
            }

            _isRefreshing = true;

            final refreshSuccess = await _refreshToken();

            _isRefreshing = false;

            if (refreshSuccess) {
              final newToken = await SharedPref.getToken(
                StorageKeys.accessToken,
              );

              // Retry original request
              requestOptions.headers['Authorization'] = 'Bearer $newToken';
              requestOptions.extra['retried'] = true;

              final response = await dio.fetch(requestOptions);
              handler.resolve(response);

              // Retry queued requests
              for (final req in _retryQueue) {
                req.headers['Authorization'] = 'Bearer $newToken';
                dio.fetch(req);
              }
              _retryQueue.clear();

              return;
            }

            // ❌ Refresh token expired → LOGOUT
            await SharedPref.clear();
            // _forceLogout();
            return handler.reject(e);
          }

          // ───── 403 → FORBIDDEN ─────
          if (statusCode == 403) {
            _showError("You don't have permission");
          }

          handler.reject(e);
        },
      ),
    );
  }

  // ─────────────────────────────────────────────────────
  // REFRESH TOKEN API
  // ─────────────────────────────────────────────────────

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await SharedPref.getToken(StorageKeys.refreshToken);

      if (refreshToken == null || refreshToken.isEmpty) {
        return false;
      }

      final response = await dio.post(
        ApiEndpoints.refreshToken,
        data: {"refresh_token": refreshToken},
        options: Options(headers: {HttpHeaders.authorizationHeader: null}),
      );

      await SharedPref.save(
        key: StorageKeys.accessToken,
        value: response.data['access_token'],
      );

      await SharedPref.save(
        key: StorageKeys.refreshToken,
        value: response.data['refresh_token'],
      );

      return true;
    } catch (e) {
      return false;
    }
  }

  // ─────────────────────────────────────────────────────
  // FORCE LOGOUT
  // ─────────────────────────────────────────────────────

  void _forceLogout() {
    Get.offAll(() => LoginView(), binding: LoginBinding());
  }

  void _showError(String message) {
    Get.snackbar("Error", message, snackPosition: SnackPosition.BOTTOM);
  }

  // ─────────────────────────────────────────────────────
  // HTTP METHODS
  // ─────────────────────────────────────────────────────

  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      return await dio.get(endpoint, queryParameters: queryParams);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> post(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      return await dio.post(endpoint, data: data, queryParameters: queryParams);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> put(String endpoint, {dynamic data}) async {
    try {
      return await dio.put(endpoint, data: data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> delete(String endpoint, {dynamic data}) async {
    try {
      return await dio.delete(endpoint, data: data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // ─────────────────────────────────────────────────────
  // ERROR HANDLER
  // ─────────────────────────────────────────────────────

  Exception _handleError(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return Exception("Connection timeout");

        case DioExceptionType.sendTimeout:
          return Exception("Request timeout");

        case DioExceptionType.receiveTimeout:
          return Exception("Server timeout");

        case DioExceptionType.badResponse:
          return Exception(
            error.response?.data?['message'] ??
                "Server error (${error.response?.statusCode})",
          );

        case DioExceptionType.cancel:
          return Exception("Request cancelled");

        case DioExceptionType.unknown:
        default:
          return Exception("No internet connection");
      }
    }
    return Exception("Unexpected error");
  }
}
