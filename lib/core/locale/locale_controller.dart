import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LocaleController extends GetxController {
  final _box = GetStorage();
  final _key = 'lang';

  // الخصائص المطلوبة في الـ main.dart
  Locale get currentLocale {
    String? lang = _box.read(_key);
    if (lang == 'en') {
      return const Locale('en', 'US');
    }
    return const Locale('ar', 'YE');
  }

  void toggleLanguage() {
    String newLang = Get.locale?.languageCode == 'ar' ? 'en' : 'ar';
    _box.write(_key, newLang);
    Get.updateLocale(Locale(newLang, newLang == 'ar' ? 'YE' : 'US'));
  }
}