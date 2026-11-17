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
