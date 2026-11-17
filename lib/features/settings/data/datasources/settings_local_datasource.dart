import 'package:get_storage/get_storage.dart';
import '../../../../core/constants/app_constants.dart';

class SettingsLocalDataSource {
  final GetStorage _box = GetStorage(AppConstants.storageName);
  
  Future<void> saveNotificationSetting(bool value) async => await _box.write('notifications', value);
  bool getNotificationSetting() => _box.read('notifications') ?? true;
}