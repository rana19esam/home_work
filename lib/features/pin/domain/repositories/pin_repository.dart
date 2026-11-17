abstract class PinRepository {
  Future<void> savePin(String pin);
  String? getPin();
}
