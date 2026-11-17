import 'package:get/get.dart';
import '../features/splash/presentation/screens/splash_screen.dart';
import '../features/splash/presentation/bindings/splash_binding.dart';
import '../features/pin/presentation/screens/pin_screen.dart';
import '../features/pin/presentation/bindings/pin_binding.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/home/presentation/bindings/home_binding.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import '../features/settings/presentation/bindings/settings_binding.dart';
import '../core/middlewares/pin_guard.dart';
import '../core/errors/not_found_screen.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: '/',
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: '/pin',
      page: () => const PinScreen(),
      binding: PinBinding(),
    ),
    GetPage(
      name: '/home',
      page: () => const HomeScreen(),
      binding: HomeBinding(),
      middlewares: [PinGuard()], // حماية المسار بالميدلوير
    ),
    GetPage(
      name: '/settings',
      page: () => const SettingsScreen(),
      binding: SettingsBinding(),
      middlewares: [PinGuard()],
    ),
    // مسار ديناميكي (Dynamic Route)
    GetPage(
      name: '/about/:section',
      page: () => const AboutScreen(), // شاشة مخصصة لعرض الباراميترات
    ),
  ];

  // صفحة الخطأ 404 (Unknown Route)
  static final unknownRoute = GetPage(
    name: '/404',
    page: () => const NotFoundScreen(),
  );
}