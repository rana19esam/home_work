import 'package:get/get.dart';
import '../data/repositories/auth_repository.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository;

  AuthController(this._authRepository);

  final RxBool isLoading = false.obs;

  Future<void> login(String username, String password) async {
    isLoading.value = true;
    try {
      await _authRepository.login(username: username, password: password);
      Get.offAllNamed('/categories');
    } catch (e) {
      Get.snackbar('خطأ في الدخول', e.toString().replaceFirst('Exception: ', ''));
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register(String username, String email, String password) async {
    isLoading.value = true;
    try {
      await _authRepository.register(
        username: username,
        email: email,
        password: password,
      );
      Get.snackbar('تم الإنشاء', 'تم إنشاء الحساب بنجاح، سجلي الدخول الآن');
      Get.offNamed('/login');
    } catch (e) {
      Get.snackbar('خطأ في التسجيل', e.toString().replaceFirst('Exception: ', ''));
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
    Get.offAllNamed('/login');
  }
}