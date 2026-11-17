import 'package:get/get.dart';
import '../controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    // استبدلنا lazyPut بـ put لكي يعمل المتحكم فوراً عند فتح الشاشة
    Get.put(SplashController());
  }
}