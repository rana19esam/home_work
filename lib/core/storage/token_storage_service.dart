import 'package:get_storage/get_storage.dart';

class TokenStorageService {
  static const String _tokenKey = 'auth_access_token';
  final GetStorage _box = GetStorage();

  String? getToken() => _box.read<String>(_tokenKey);

  Future<void> saveToken(String token) async {
    await _box.write(_tokenKey, token);
  }

  Future<void> clearToken() async {
    await _box.remove(_tokenKey);
  }

  bool get hasToken {
    final token = getToken();
    return token != null && token.trim().isNotEmpty;
  }
}