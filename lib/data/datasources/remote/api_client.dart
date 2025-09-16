import 'package:dio/dio.dart';
import 'package:glasses/application.dart';
import 'package:glasses/data/datasources/remote/api_interceptor.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ApiClient {
  final StorageRepository storage;
  late final Dio _dio;

  ApiClient({required this.storage}) {
    _dio = Dio();
    _settingDefaultHeaders();
    // add the interceptor here:
    _dio.interceptors.add(ApiInterceptor());
  }

  void _settingDefaultHeaders() {
    Map<String, dynamic> headers = {};
    headers[Headers.contentTypeHeader] = 'application/json';
    headers[Headers.acceptHeader] = 'application/json';

    if (storage.getAccessToken() != null) {
      headers['Authorization'] = 'Bearer ${storage.getAccessToken()}';
    }

    _dio
      ..options.baseUrl = RemoteConfig().kBaseURL
      ..options.headers = headers
      ..options.connectTimeout = const Duration(seconds: 30)
      ..options.receiveTimeout = const Duration(seconds: 30)
      ..options.responseType = ResponseType.json;
  }

  /// * GET
  Future<Response<dynamic>> get(
    String url, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    LogUtils.methodIn();
    LogUtils.d("[GET]::[URL=$url]");
    LogUtils.d("[GET]::[BASE_URL=${_dio.options.baseUrl}]");
    LogUtils.d("[GET]::[HEADERS=${_dio.options.headers}]");
    try {
      _settingDefaultHeaders();
      final response = await _dio.get(
        url,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      LogUtils.d("[GET]::[RESPONSES=$response]");
      return response;
    } on DioException {
      rethrow;
    } finally {
      LogUtils.methodOut();
    }
  }

  /// * POST
  Future<Response<dynamic>> post(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    LogUtils.methodIn();
    LogUtils.d("[POST]::[URL=$uri]");
    LogUtils.d("[POST]::[BASE_URL=${_dio.options.baseUrl}]");
    LogUtils.d("[POST]::[HEADERS=${_dio.options.headers}]");
    try {
      _settingDefaultHeaders();
      final response = await _dio.post(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      LogUtils.d("[POST]::[RESPONSE_STATUS=${response.statusCode}]");
      LogUtils.d("[POST]::[RESPONSE_DATA=${response.data}]");
      return response;
    } on DioException catch (e) {
      LogUtils.e("[POST]::[ERROR_TYPE=${e.type}]");
      LogUtils.e("[POST]::[ERROR_MESSAGE=${e.message}]");
      if (e.response != null) {
        LogUtils.e("[POST]::[ERROR_RESPONSE_STATUS=${e.response?.statusCode}]");
        LogUtils.e("[POST]::[ERROR_RESPONSE_DATA=${e.response?.data}]");
      }
      rethrow;
    }
  }

  /// * PUT
  Future<Response<dynamic>> put(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    LogUtils.methodIn();
    LogUtils.d("[PUT]::[URL=$uri]");
    LogUtils.d("[PUT]::[BASE_URL=${_dio.options.baseUrl}]");
    LogUtils.d("[PUT]::[HEADERS=${_dio.options.headers}]");
    try {
      _settingDefaultHeaders();
      final response = await _dio.put(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  /// * PATCH
  Future<Response<dynamic>> patch(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    LogUtils.methodIn();
    LogUtils.d("[PATCH]::[URL=$uri]");
    LogUtils.d("[PATCH]::[BASE_URL=${_dio.options.baseUrl}]");
    LogUtils.d("[PATCH]::[HEADERS=${_dio.options.headers}]");
    try {
      _settingDefaultHeaders();
      final response = await _dio.patch(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  /// * DELETE
  Future<dynamic> delete(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    LogUtils.methodIn();
    LogUtils.d("[DELETE]::[URL=$uri]");
    LogUtils.d("[DELETE]::[BASE_URL=${_dio.options.baseUrl}]");
    LogUtils.d("[DELETE]::[HEADERS=${_dio.options.headers}]");
    try {
      final response = await _dio.delete(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  /// * UPLOAD IMAGES
  Future<Response<dynamic>> uploadImages(
    String uri, {
    required TechnicianImageType type,
    required List<String> filePaths,
    Map<String, dynamic>? additionalData,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    LogUtils.methodIn();
    LogUtils.d("[UPLOAD IMAGE]::[URL=$uri]");
    LogUtils.d("[UPLOAD IMAGE]::[BASE_URL=${_dio.options.baseUrl}]");
    LogUtils.d("[UPLOAD IMAGE]::[HEADERS=${_dio.options.headers}]");

    try {
      _settingDefaultHeaders();

      // Prepare form data
      final formData = FormData.fromMap({
        'type': type.value,
        'files': await Future.wait(filePaths.map(
          (e) => MultipartFile.fromFile(e, filename: e.split('/').last),
        )),
        if (additionalData != null) ...additionalData,
      });

      final response = await _dio.post(
        uri,
        data: formData,
        options: options ?? Options(contentType: 'multipart/form-data'),
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      return response;
    } on DioException {
      rethrow;
    } finally {
      LogUtils.methodOut();
    }
  }

  /// * UPLOAD IMAGE
  Future<Response<dynamic>> uploadImage(
    String uri, {
    required String filePath,
    Map<String, dynamic>? additionalData,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    LogUtils.methodIn();
    LogUtils.d("[UPLOAD IMAGE]::[URL=$uri]");
    LogUtils.d("[UPLOAD IMAGE]::[BASE_URL=${_dio.options.baseUrl}]");
    LogUtils.d("[UPLOAD IMAGE]::[HEADERS=${_dio.options.headers}]");

    try {
      _settingDefaultHeaders();

      // Prepare form data
      final fileName = filePath.split('/').last;
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath, filename: fileName),
        if (additionalData != null) ...additionalData,
      });

      final response = await _dio.post(
        uri,
        data: formData,
        options: options ?? Options(contentType: 'multipart/form-data'),
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      return response;
    } on DioException {
      rethrow;
    } finally {
      LogUtils.methodOut();
    }
  }
}
