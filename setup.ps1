# ==========================================
# EJAR - Full Flutter Clean Architecture Setup
# GetX + GetStorage + Dark/Light Theme + Localization + PIN
# ==========================================

Write-Host "Starting complete Ejar project setup..." -ForegroundColor Cyan

# 1. Update pubspec project name
if (Test-Path "pubspec.yaml") {
    (Get-Content "pubspec.yaml" -Raw) -replace '(?m)^name:.*$', 'name: ejar' | Set-Content "pubspec.yaml" -Encoding utf8
}

# 2. Install packages
flutter pub add get
flutter pub add get_storage
flutter pub add shared_preferences

# 3. Create directories
$dirs = @(
    "lib/core/constants",
    "lib/core/theme",
    "lib/core/locale",
    "lib/core/utils",
    "lib/routes",

    "lib/features/splash/data/datasources",
    "lib/features/splash/data/models",
    "lib/features/splash/data/repositories",
    "lib/features/splash/domain/entities",
    "lib/features/splash/domain/repositories",
    "lib/features/splash/domain/usecases",
    "lib/features/splash/presentation/controllers",
    "lib/features/splash/presentation/bindings",
    "lib/features/splash/presentation/screens",

    "lib/features/pin/data/datasources",
    "lib/features/pin/data/models",
    "lib/features/pin/data/repositories",
    "lib/features/pin/domain/entities",
    "lib/features/pin/domain/repositories",
    "lib/features/pin/domain/usecases",
    "lib/features/pin/presentation/controllers",
    "lib/features/pin/presentation/bindings",
    "lib/features/pin/presentation/screens",

    "lib/features/home/data/datasources",
    "lib/features/home/data/models",
    "lib/features/home/data/repositories",
    "lib/features/home/domain/entities",
    "lib/features/home/domain/repositories",
    "lib/features/home/domain/usecases",
    "lib/features/home/presentation/controllers",
    "lib/features/home/presentation/bindings",
    "lib/features/home/presentation/screens"
)

$dirs | ForEach-Object {
    New-Item -ItemType Directory -Path $_ -Force | Out-Null
}

# 4. App Constants
@'
class AppConstants {
  AppConstants._();

  static const String appName = 'Ejar';
  static const String appVersion = '1.0.0';
  static const String storageName = 'ejar_storage';
}
'@ | Set-Content "lib/core/constants/app_constants.dart" -Encoding utf8

# 5. App Theme
@'
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color primaryColor = Color(0xFF1565C0);
  static const Color lightBackground = Color(0xFFF8F9FA);
  static const Color darkBackground = Color(0xFF121212);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.dark,
    ),
  );
}
'@ | Set-Content "lib/core/theme/app_theme.dart" -Encoding utf8

# 6. Theme Controller
@'
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final _box = GetStorage();
  final _key = 'isDarkMode';

  bool get isDarkMode => _box.read(_key) ?? false;

  ThemeMode get theme => isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    bool newMode = !isDarkMode;
    _box.write(_key, newMode);
    Get.changeThemeMode(newMode ? ThemeMode.dark : ThemeMode.light);
    update();
  }
}
'@ | Set-Content "lib/core/theme/theme_controller.dart" -Encoding utf8

# 7. App Translations
@'
import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en': {
          'appName': 'Ejar',
          'welcome': 'Welcome to Ejar',
          'toggle_theme': 'Toggle Theme',
          'change_lang': 'العربية',
          'pin_title_create': 'Create New PIN',
          'pin_title_enter': 'Enter PIN',
          'pin_subtitle': 'Please enter a 4-digit code',
          'pin_success': 'PIN saved successfully',
          'pin_error': 'Incorrect PIN',
          'success': 'Success',
          'notice': 'Notice',
        },
        'ar': {
          'appName': 'إيجار',
          'welcome': 'أهلاً بك في إيجار',
          'toggle_theme': 'تبديل الثيم',
          'change_lang': 'English',
          'pin_title_create': 'إنشاء رمز حماية جديد',
          'pin_title_enter': 'أدخل رمز الحماية',
          'pin_subtitle': 'الرجاء إدخال رمز مكون من 4 أرقام',
          'pin_success': 'تم حفظ رمز الحماية بنجاح',
          'pin_error': 'رمز الحماية غير صحيح',
          'success': 'نجاح',
          'notice': 'تنبيه',
        },
      };
}
'@ | Set-Content "lib/core/locale/app_translations.dart" -Encoding utf8

# 8. Locale Controller
@'
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LocaleController extends GetxController {
  final _box = GetStorage();
  final _key = 'lang_code';

  Locale get initialLocale {
    String? langCode = _box.read(_key);
    if (langCode == null) {
      return const Locale('ar', 'YE');
    }
    return Locale(langCode);
  }

  void changeLanguage(String langCode) {
    Locale locale = Locale(langCode);
    Get.updateLocale(locale);
    _box.write(_key, langCode);
    update();
  }

  void toggleLanguage() {
    String currentLang = Get.locale?.languageCode ?? 'ar';
    if (currentLang == 'ar') {
      changeLanguage('en');
    } else {
      changeLanguage('ar');
    }
  }
}
'@ | Set-Content "lib/core/locale/locale_controller.dart" -Encoding utf8

# 9. App Routes
@'
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String pin = '/pin';
  static const String home = '/home';
}
'@ | Set-Content "lib/routes/app_routes.dart" -Encoding utf8

# 10. App Pages
@'
import 'package:get/get.dart';
import '../features/splash/presentation/bindings/splash_binding.dart';
import '../features/splash/presentation/screens/splash_screen.dart';
import '../features/pin/presentation/bindings/pin_binding.dart';
import '../features/pin/presentation/screens/pin_screen.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.pin,
      page: () => const PinScreen(),
      binding: PinBinding(),
    ),
  ];
}
'@ | Set-Content "lib/routes/app_pages.dart" -Encoding utf8

# 11. Splash Controller
@'
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _navigateToPin();
  }

  void _navigateToPin() async {
    await Future.delayed(const Duration(seconds: 2));
    Get.offNamed(AppRoutes.pin);
  }
}
'@ | Set-Content "lib/features/splash/presentation/controllers/splash_controller.dart" -Encoding utf8

# 12. Splash Binding
@'
import 'package:get/get.dart';
import '../controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
  }
}
'@ | Set-Content "lib/features/splash/presentation/bindings/splash_binding.dart" -Encoding utf8

# 13. Splash Screen
@'
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../../../core/locale/locale_controller.dart';
import '../controllers/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final localeController = Get.find<LocaleController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton.icon(
            onPressed: () {
              localeController.toggleLanguage();
            },
            icon: const Icon(Icons.language, size: 20),
            label: Text(
              'change_lang'.tr,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 4),
          GetBuilder<ThemeController>(
            builder: (controller) => IconButton(
              icon: Icon(
                controller.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                color: controller.isDarkMode ? Colors.amber : Colors.blueGrey,
              ),
              onPressed: () {
                controller.toggleTheme();
              },
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.home_work_rounded,
              size: 90,
              color: Color(0xFF1565C0),
            ),
            const SizedBox(height: 20),
            Text(
              'appName'.tr,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'welcome'.tr,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
'@ | Set-Content "lib/features/splash/presentation/screens/splash_screen.dart" -Encoding utf8

# 14. Pin Local Datasource
@'
import 'package:get_storage/get_storage.dart';
import '../../../../core/constants/app_constants.dart';

class PinLocalDataSource {
  final GetStorage _box = GetStorage(AppConstants.storageName);
  static const String _pinKey = 'user_pin';

  Future<void> savePin(String pin) async {
    await _box.write(_pinKey, pin);
  }

  String? getPin() {
    return _box.read(_pinKey);
  }
}
'@ | Set-Content "lib/features/pin/data/datasources/pin_local_datasource.dart" -Encoding utf8

# 15. Pin Repository Interface
@'
abstract class PinRepository {
  Future<void> savePin(String pin);
  String? getPin();
}
'@ | Set-Content "lib/features/pin/domain/repositories/pin_repository.dart" -Encoding utf8

# 16. Pin Repository Impl
@'
import '../../domain/repositories/pin_repository.dart';
import '../datasources/pin_local_datasource.dart';

class PinRepositoryImpl implements PinRepository {
  final PinLocalDataSource dataSource;

  PinRepositoryImpl(this.dataSource);

  @override
  Future<void> savePin(String pin) => dataSource.savePin(pin);

  @override
  String? getPin() => dataSource.getPin();
}
'@ | Set-Content "lib/features/pin/data/repositories/pin_repository_impl.dart" -Encoding utf8

# 17. Pin UseCase
@'
import '../repositories/pin_repository.dart';

class ManagePinUseCase {
  final PinRepository repository;

  ManagePinUseCase(this.repository);

  Future<void> savePin(String pin) => repository.savePin(pin);
  
  String? getSavedPin() => repository.getPin();
  
  bool hasPin() {
    final pin = repository.getPin();
    return pin != null && pin.isNotEmpty;
  }
}
'@ | Set-Content "lib/features/pin/domain/usecases/manage_pin_usecase.dart" -Encoding utf8

# 18. Pin Controller
@'
import 'package:get/get.dart';
import '../../domain/usecases/manage_pin_usecase.dart';
import '../../../../routes/app_routes.dart';

class PinController extends GetxController {
  final ManagePinUseCase _managePinUseCase;

  PinController(this._managePinUseCase);

  var enteredPin = ''.obs;
  
  bool get isCreatingPin => !_managePinUseCase.hasPin();

  void addDigit(String digit) {
    if (enteredPin.value.length < 4) {
      enteredPin.value += digit;
      if (enteredPin.value.length == 4) {
        _handlePinComplete();
      }
    }
  }

  void removeDigit() {
    if (enteredPin.value.isNotEmpty) {
      enteredPin.value = enteredPin.value.substring(0, enteredPin.value.length - 1);
    }
  }

  void _handlePinComplete() async {
    if (isCreatingPin) {
      await _managePinUseCase.savePin(enteredPin.value);
      Get.snackbar('success'.tr, 'pin_success'.tr, snackPosition: SnackPosition.BOTTOM);
      Get.offAllNamed(AppRoutes.home);
    } else {
      String? savedPin = _managePinUseCase.getSavedPin();
      if (enteredPin.value == savedPin) {
        Get.offAllNamed(AppRoutes.home);
      } else {
        Get.snackbar('notice'.tr, 'pin_error'.tr, snackPosition: SnackPosition.BOTTOM);
        enteredPin.value = '';
      }
    }
  }
}
'@ | Set-Content "lib/features/pin/presentation/controllers/pin_controller.dart" -Encoding utf8

# 19. Pin Binding
@'
import 'package:get/get.dart';
import '../../data/datasources/pin_local_datasource.dart';
import '../../data/repositories/pin_repository_impl.dart';
import '../../domain/repositories/pin_repository.dart';
import '../../domain/usecases/manage_pin_usecase.dart';
import '../controllers/pin_controller.dart';

class PinBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PinLocalDataSource());
    Get.lazyPut<PinRepository>(() => PinRepositoryImpl(Get.find()));
    Get.lazyPut(() => ManagePinUseCase(Get.find()));
    Get.lazyPut(() => PinController(Get.find()));
  }
}
'@ | Set-Content "lib/features/pin/presentation/bindings/pin_binding.dart" -Encoding utf8

# 20. Pin Screen
@'
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pin_controller.dart';

class PinScreen extends GetView<PinController> {
  const PinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_outline_rounded, size: 70, color: Color(0xFF1565C0)),
              const SizedBox(height: 20),
              Obx(() => Text(
                    controller.isCreatingPin ? 'pin_title_create'.tr : 'pin_title_enter'.tr,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  )),
              const SizedBox(height: 10),
              Text(
                'pin_subtitle'.tr,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 40),
              
              Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (index) {
                      bool isFilled = index < controller.enteredPin.value.length;
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isFilled ? const Color(0xFF1565C0) : Colors.transparent,
                          border: Border.all(color: const Color(0xFF1565C0), width: 2),
                        ),
                      );
                    }),
                  )),
              const SizedBox(height: 50),

              Expanded(
                child: GridView.builder(
                  itemCount: 12,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 1.5,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                  ),
                  itemBuilder: (context, index) {
                    if (index == 9) return const SizedBox();
                    if (index == 10) {
                      return _buildNumButton('0');
                    }
                    if (index == 11) {
                      return IconButton(
                        onPressed: () => controller.removeDigit(),
                        icon: const Icon(Icons.backspace_outlined, size: 28),
                      );
                    }
                    return _buildNumButton('${index + 1}');
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumButton(String number) {
    return InkWell(
      onTap: () => controller.addDigit(number),
      borderRadius: BorderRadius.circular(40),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.withOpacity(0.1),
        ),
        child: Text(
          number,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
'@ | Set-Content "lib/features/pin/presentation/screens/pin_screen.dart" -Encoding utf8

# 21. Main.dart
@'
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'core/constants/app_constants.dart';
import 'core/locale/app_translations.dart';
import 'core/locale/locale_controller.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init(AppConstants.storageName);

  Get.put(ThemeController());
  Get.put(LocaleController());

  runApp(const EjarApp());
}

class EjarApp extends StatelessWidget {
  const EjarApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final localeController = Get.find<LocaleController>();

    return GetMaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: localeController.initialLocale,
      fallbackLocale: const Locale('ar', 'YE'),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeController.theme,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
'@ | Set-Content "lib/main.dart" -Encoding utf8

# 22. Widget Test Fix
@'
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ejar/main.dart';

void main() {
  testWidgets('Ejar app smoke test', (WidgetTester x) async {
    await x.pumpWidget(const EjarApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
'@ | Set-Content "test/widget_test.dart" -Encoding utf8

# 23. Get dependencies & Analyze
flutter pub get

Write-Host ""
Write-Host "==================================================" -ForegroundColor Green
Write-Host " EJAR COMPLETE CLEAN ARCHITECTURE SETUP SUCCESS! " -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Green
Write-Host ""

flutter analyze
Write-Host "Run your project using: flutter run" -ForegroundColor Cyan