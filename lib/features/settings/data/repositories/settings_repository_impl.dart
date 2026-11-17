import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_datasource.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDataSource dataSource;
  SettingsRepositoryImpl(this.dataSource);

  @override
  Future<void> setNotifications(bool val) => dataSource.saveNotificationSetting(val);

  @override
  bool getNotifications() => dataSource.getNotificationSetting();
}