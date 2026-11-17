import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/services/storage_service.dart';
import 'core/services/session_service.dart';
import 'core/theme/theme_controller.dart';
import 'core/locale/locale_controller.dart';
import 'routes/app_pages.dart';
import 'core/locale/app_translations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 1. تسجيل خدمة التخزين أولاً
  await Get.putAsync(() => StorageService().init());
  
  // 2. تسجيل خدمة الجلسة بشكل دائم لكي تظل محفوظة في الذاكرة
  Get.put(SessionService(), permanent: true);
  
  // 3. تسجيل متحكمات الثيم واللغة
  Get.put(ThemeController());
  Get.put(LocaleController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final localeController = Get.find<LocaleController>();

    return GetMaterialApp(
      title: 'Ejar',
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: localeController.currentLocale,
      fallbackLocale: const Locale('ar', 'YE'),
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeController.themeMode,
      initialRoute: '/',
      getPages: AppPages.pages,
      unknownRoute: AppPages.unknownRoute,
    );
  }
}