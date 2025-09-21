import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';

import '../services/device_info_service.dart';
import '../services/network_service.dart';
import '../services/storage_service.dart';
import 'api_response.dart';

class ApiClient {
  static const String baseUrl = "https://taseese.org";
  late final Dio _dio;
  final NetworkService _networkService;
  final DeviceInfoService _deviceInfoService;
  final StorageService _storageService;

  ApiClient({
    required NetworkService networkService,
    required DeviceInfoService deviceInfoService,
    required StorageService storageService,
  }) : _networkService = networkService,
       _deviceInfoService = deviceInfoService,
       _storageService = storageService {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 10),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );

    (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) {
            if (kDebugMode) return true;
            return false;
          };
      return client;
    };

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _getAuthToken();
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }

          final deviceDetails = await _deviceInfoService.getDeviceDetails();

          if (options.data is Map<String, dynamic>) {
            (options.data as Map<String, dynamic>).addAll(deviceDetails);
          } else if (options.data is FormData) {
            final form = options.data as FormData;
            deviceDetails.forEach((k, v) {
              form.fields.add(MapEntry(k, v.toString()));
            });
          } else if (options.data == null &&
              options.method.toUpperCase() == 'POST') {
            options.data = Map<String, dynamic>.from(deviceDetails);
          }

          if (kDebugMode) {
            debugPrint("➡️ REQUEST: ${options.method} ${options.uri}");
            debugPrint("Headers: ${options.headers}");
            debugPrint("Data: ${options.data}");
          }

          handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            debugPrint("✅ RESPONSE[${response.statusCode}]: ${response.data}");
          }
          handler.next(response);
        },
        onError: (error, handler) async {
          if (kDebugMode) {
            debugPrint("❌ ERROR: ${error.message}");
          }

          final isTimeout =
              error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.receiveTimeout ||
              error.type == DioExceptionType.sendTimeout;
          if (isTimeout) {
            try {
              final opts = error.requestOptions;
              final cloneReq = await _dio.request(
                opts.path,
                data: opts.data,
                options: Options(method: opts.method, headers: opts.headers),
              );
              return handler.resolve(cloneReq);
            } catch (_) {
              return handler.next(error);
            }
          }

          handler.next(error);
        },
      ),
    );
  }

  Future<String?> _getAuthToken() async {
    try {
      return await _storageService.read("auth_token");
    } catch (_) {
      return null;
    }
  }

  Future<ApiResponse> post(
    String endpoint,
    Map<String, dynamic> body, {
    CancelToken? cancelToken,
  }) async {
    if (!await _networkService.hasConnection()) {
      return ApiResponse.error(
        backendMessage: "No internet connection. Please check your network.",
        statusCode: 0,
      );
    }

    try {
      final response = await _dio.post(
        endpoint,
        data: body,
        cancelToken: cancelToken,
      );

      final statusCode = response.statusCode ?? 500;
      final json = response.data;

      final bool apiStatus = json is Map && (json['status'] ?? true);
      final String? apiMessage = json is Map
          ? json['message']?.toString()
          : null;

      if (statusCode >= 200 && statusCode < 300 && apiStatus) {
        return ApiResponse.success(
          data: json,
          message: apiMessage,
          statusCode: statusCode,
        );
      } else {
        return ApiResponse.error(
          data: json,
          backendMessage: apiMessage,
          statusCode: statusCode,
        );
      }
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 500;
      final responseData = e.response?.data;
      final String? backendMessage = responseData is Map
          ? responseData['message']?.toString()
          : e.message;

      return ApiResponse.error(
        data: responseData,
        backendMessage: backendMessage ?? "Request error",
        statusCode: statusCode,
      );
    } catch (_) {
      return ApiResponse.error(
        backendMessage: "Unexpected error occurred. Please try again.",
        statusCode: 500,
      );
    }
  }

  Future<ApiResponse> get(
    String endpoint, {
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async {
    if (!await _networkService.hasConnection()) {
      return ApiResponse.error(
        backendMessage: "No internet connection. Please check your network.",
        statusCode: 0,
      );
    }

    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: query,
        cancelToken: cancelToken,
      );

      final statusCode = response.statusCode ?? 500;
      final json = response.data;

      final bool apiStatus = json is Map && (json['status'] ?? true);
      final String? apiMessage = json is Map
          ? json['message']?.toString()
          : null;

      if (statusCode >= 200 && statusCode < 300 && apiStatus) {
        return ApiResponse.success(
          data: json,
          message: apiMessage,
          statusCode: statusCode,
        );
      } else {
        return ApiResponse.error(
          data: json,
          backendMessage: apiMessage,
          statusCode: statusCode,
        );
      }
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 500;
      final responseData = e.response?.data;
      final String? backendMessage = responseData is Map
          ? responseData['message']?.toString()
          : e.message;

      return ApiResponse.error(
        data: responseData,
        backendMessage: backendMessage ?? "Request error",
        statusCode: statusCode,
      );
    } catch (_) {
      return ApiResponse.error(
        backendMessage: "Unexpected error occurred. Please try again.",
        statusCode: 500,
      );
    }
  }
}
