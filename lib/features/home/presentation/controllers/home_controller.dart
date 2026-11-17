import 'package:get/get.dart';

class HomeController extends GetxController with StateMixin<List<String>> {
  @override // تصحيح الخطأ هنا
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  void fetchHomeData() async {
    change(null, status: RxStatus.loading());
    try {
      await Future.delayed(const Duration(seconds: 1));
      List<String> items = ['عقار الشروق السكني', 'عقار الأمل التجاري', 'شاليهات الواحة'];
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