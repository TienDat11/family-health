import 'dart:async';

import 'package:dio/dio.dart';
import 'package:glasses/application.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/requests/refresh_token_credentials.dart';
import 'package:glasses/data/responses/api_token_response.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ApiInterceptor extends Interceptor {
  ApiInterceptor({
    required StorageRepository storage,
    required Dio dio,
  })  : _storage = storage,
        _dio = dio;

  final StorageRepository _storage;
  final Dio _dio;

  Completer<ApiTokenResponse>? _refreshCompleter;
  bool _isForcingLogout = false;

  static const String _retryAfterRefreshKey = 'retryAfterRefresh';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    LogUtils.d('[REQ] ${options.method} ${options.uri}');
    LogUtils.d('[REQ HEADERS] ${options.headers}');
    LogUtils.d('[REQ DATA] ${options.data}');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    LogUtils.d('[RESP] STATUS: ${response.statusCode}');
    LogUtils.d('[RESP] DATA: ${response.data}');
    super.onResponse(response, handler);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    LogUtils.e('[ERR] TYPE: ${err.type}');
    LogUtils.e('[ERR] STATUS: ${err.response?.statusCode}');
    LogUtils.e('[ERR] DATA: ${err.response?.data}');

    if (_shouldAttemptRefresh(err)) {
      try {
        final ApiTokenResponse refreshedTokens = await _refreshToken();
        final RequestOptions requestOptions = err.requestOptions
          ..headers['Authorization'] = 'Bearer ${refreshedTokens.accessToken}'
          ..extra[_retryAfterRefreshKey] = true;

        final Response<dynamic> retryResponse = await _dio.fetch(requestOptions);
        handler.resolve(retryResponse);
        return;
      } catch (refreshError, stackTrace) {
        LogUtils.e('[REFRESH] Failed to refresh token: $refreshError');
        LogUtils.e('[REFRESH] StackTrace: $stackTrace');
        _handleRefreshFailure();
      }
    }

    // Example: redirect to OopsRoute on 500
    if (err.response?.statusCode == 500) {
      AppNavigationService.instance.navigateToRoute('/oops');
    }

    super.onError(err, handler);
  }

  bool _shouldAttemptRefresh(DioException err) {
    if (err.response?.statusCode != 401) {
      return false;
    }

    final RequestOptions requestOptions = err.requestOptions;

    if (requestOptions.extra[_retryAfterRefreshKey] == true) {
      return false;
    }

    // Avoid attempting to refresh when calling refresh endpoint itself.
    if (requestOptions.path == ApiEndpoints.refreshToken) {
      return false;
    }

    final String? refreshToken = _storage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      return false;
    }

    return true;
  }

  Future<ApiTokenResponse> _refreshToken() async {
    if (_refreshCompleter != null) {
      return _refreshCompleter!.future;
    }

    _refreshCompleter = Completer<ApiTokenResponse>();

    try {
      final String? currentAccessToken = _storage.getAccessToken();
      final String? currentRefreshToken = _storage.getRefreshToken();

      if (currentAccessToken == null ||
          currentAccessToken.isEmpty ||
          currentRefreshToken == null ||
          currentRefreshToken.isEmpty) {
        throw StateError('Missing token information while attempting refresh.');
      }

      final Dio refreshDio = Dio(
        BaseOptions(
          baseUrl: _dio.options.baseUrl,
          connectTimeout: _dio.options.connectTimeout,
          receiveTimeout: _dio.options.receiveTimeout,
          headers: <String, dynamic>{
            Headers.contentTypeHeader: Headers.jsonContentType,
            Headers.acceptHeader: 'application/json',
          },
        ),
      );

      final Response<dynamic> response = await refreshDio.post<dynamic>(
        ApiEndpoints.refreshToken,
        data: RefreshTokenCredentials(
          accessToken: currentAccessToken,
          refreshToken: currentRefreshToken,
        ).toJson(),
      );

      final ApiTokenResponse tokenResponse =
          ApiTokenResponse.fromJson(response.data as Map<String, dynamic>);

      _storage
        ..setAccessToken(tokenResponse.accessToken)
        ..setRefreshToken(tokenResponse.refreshToken);

      _dio.options.headers['Authorization'] =
          'Bearer ${tokenResponse.accessToken}';

      _refreshCompleter!.complete(tokenResponse);
      return tokenResponse;
    } catch (error, stackTrace) {
      _refreshCompleter!.completeError(error, stackTrace);
      rethrow;
    } finally {
      _refreshCompleter = null;
    }
  }

  void _handleRefreshFailure() {
    if (_isForcingLogout) {
      return;
    }
    _isForcingLogout = true;
    _storage.clear();
    AppNavigationService.instance.navigateToRoute('/');
    Future<void>.delayed(const Duration(milliseconds: 500), () {
      _isForcingLogout = false;
    });
  }
}
