import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'controllers/auth_controller.dart';
import 'controllers/category_controller.dart';
import 'core/middleware/auth_guard_middleware.dart';
import 'core/network/dio_client.dart';
import 'core/storage/token_storage_service.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/category_repository.dart';
import 'ui/screens/categories_screen.dart';
import 'ui/screens/login_screen.dart';
import 'ui/screens/register_screen.dart';

// غيّري إلى http://10.0.2.2:8000 إذا كنتِ تستخدمين محاكي Android على نفس الجهاز
const String kApiBaseUrl = 'http://127.0.0.1:8000';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  final tokenStorage = TokenStorageService();
  final dioClient = DioClient(
    baseUrl: kApiBaseUrl,
    tokenStorage: tokenStorage,
  );

  final authRepository = AuthRepository(dioClient.dio, tokenStorage);
  final categoryRepository = CategoryRepository(dioClient.dio);

  Get.put<TokenStorageService>(tokenStorage, permanent: true);
  Get.put<AuthController>(AuthController(authRepository), permanent: true);
  Get.put<CategoryController>(CategoryController(categoryRepository), permanent: true);

  runApp(Week6CategoriesApp(tokenStorage: tokenStorage));
}

class Week6CategoriesApp extends StatelessWidget {
  final TokenStorageService tokenStorage;

  const Week6CategoriesApp({super.key, required this.tokenStorage});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Week 6 Categories',
      debugShowCheckedModeBanner: false,
      initialRoute: tokenStorage.hasToken ? '/categories' : '/login',
      getPages: [
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/register', page: () => const RegisterScreen()),
        GetPage(
          name: '/categories',
          page: () => const CategoriesScreen(),
          middlewares: [AuthGuardMiddleware(tokenStorage)],
        ),
      ],
    );
  }
}