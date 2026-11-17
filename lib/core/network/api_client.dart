import 'package:get/get.dart';

class ApiClient extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = 'https://api.ejar-example.com/v1/';
    httpClient.timeout = const Duration(seconds: 30);
    
    // إضافة Headers افتراضية
    httpClient.addRequestModifier<void>((request) {
      request.headers['Authorization'] = 'Bearer token_here';
      return request;
    });
    
    super.onInit();
  }
}