import 'package:dio/dio.dart';
import '../../core/network/api_error_handler.dart';
import '../../core/storage/token_storage_service.dart';

class AuthRepository {
  final Dio _dio;
  final TokenStorageService _storage;

  AuthRepository(this._dio, this._storage);

  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      await _dio.post(
        '/auth/register',
        data: {
          'username': username,
          'email': email,
          'password': password,
        },
      );
    } on DioException catch (e) {
      throw Exception(ApiErrorHandler.parseDioError(e));
    }
  }

  Future<String> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: FormMap.from({
          'username': username,
          'password': password,
        }).toFormData(),
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );
      final token = response.data['access_token'] as String;
      await _storage.saveToken(token);
      return token;
    } on DioException catch (e) {
      throw Exception(ApiErrorHandler.parseDioError(e));
    }
  }

  Future<void> logout() async {
    await _storage.clearToken();
  }
}

class FormMap {
  final Map<String, String> _map;
  FormMap.from(this._map);
  Map<String, dynamic> toFormData() => Map<String, dynamic>.from(_map);
}