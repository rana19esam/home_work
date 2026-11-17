import 'package:get/get.dart';

class HomeController extends GetxController with StateMixin<List<String>> {
  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  void fetchHomeData() async {
    change(null, status: RxStatus.loading());
    try {
      await Future.delayed(const Duration(seconds: 1)); // محاكاة طلب جلب بيانات
      List<String> items = ['عقار رقم 1', 'عقار رقم 2', 'عقار رقم 3'];
      if (items.isEmpty) {
        change([], status: RxStatus.empty());
      } else {
        change(items, status: RxStatus.success());
      }
    } catch (e) {
      change(null, status: RxStatus.error(e.toString()));
    }
  }
}