import 'package:get/get.dart';
import '../../data/datasources/settings_local_datasource.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../../domain/repositories/settings_repository.dart';
import '../controllers/settings_controller.dart';

class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SettingsLocalDataSource());
    Get.lazyPut<SettingsRepository>(() => SettingsRepositoryImpl(Get.find()));
    Get.lazyPut(() => SettingsController(Get.find()));
  }
}