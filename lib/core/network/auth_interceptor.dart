import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../storage/token_storage_service.dart';

class AuthInterceptor extends Interceptor {
  final TokenStorageService _storage;

  AuthInterceptor(this._storage);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _storage.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      await _storage.clearToken();
      if (Get.currentRoute != '/login') {
        Get.offAllNamed('/login');
      }
    }
    handler.next(err);
  }
}