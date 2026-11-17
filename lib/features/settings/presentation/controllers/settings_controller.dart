import 'package:get/get.dart';
import '../../domain/repositories/settings_repository.dart';

class SettingsController extends GetxController {
  final SettingsRepository repository;
  SettingsController(this.repository);

  var notificationsEnabled = true.obs;

  @override
  void onInit() {
    super.onInit();
    notificationsEnabled.value = repository.getNotifications();
  }

  void toggleNotifications(bool val) {
    notificationsEnabled.value = val;
    repository.setNotifications(val);
  }
}