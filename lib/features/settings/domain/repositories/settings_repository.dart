abstract class SettingsRepository {
  Future<void> setNotifications(bool val);
  bool getNotifications();
}