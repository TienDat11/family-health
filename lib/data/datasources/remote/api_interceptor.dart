import 'package:dio/dio.dart';
import 'package:glasses/application.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ApiInterceptor extends Interceptor {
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
  void onError(DioException err, ErrorInterceptorHandler handler) {
    LogUtils.e('[ERR] TYPE: ${err.type}');
    LogUtils.e('[ERR] STATUS: ${err.response?.statusCode}');
    LogUtils.e('[ERR] DATA: ${err.response?.data}');

    // Example: redirect to OopsRoute on 500
    if (err.response?.statusCode == 500) {
      AppNavigationService.instance.navigateToRoute('/oops');
    }

    super.onError(err, handler);
  }
}
