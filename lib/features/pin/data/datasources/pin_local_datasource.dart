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
