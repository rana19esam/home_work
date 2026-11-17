import 'package:get/get.dart';

class SessionService extends GetxService {
  var isPinVerified = false.obs;
  var currentUserToken = ''.obs;

  void logout() {
    isPinVerified.value = false;
    currentUserToken.value = '';
    Get.offAllNamed('/pin');
  }
}