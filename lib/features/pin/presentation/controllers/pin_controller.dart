import 'package:get/get.dart';
import '../../domain/usecases/manage_pin_usecase.dart';
import '../../../../core/services/session_service.dart'; // تأكدي من استيراد خدمة الجلسة

class PinController extends GetxController {
  final ManagePinUseCase _managePinUseCase;

  PinController(this._managePinUseCase);

  var enteredPin = ''.obs;
  
  late final bool isCreatingPin;

  @override
  void onInit() {
    super.onInit();
    isCreatingPin = !_managePinUseCase.hasPin();
  }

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
    final sessionService = Get.find<SessionService>();

    if (isCreatingPin) {
      await _managePinUseCase.savePin(enteredPin.value);
      sessionService.isPinVerified.value = true; // تعيين حالة التحقق كصحيحة
      print("PIN Created & Verified, navigating to /home..."); // لطباعة التحقق في الـ Terminal
      Get.offAllNamed('/home');
  } else {
    String? savedPin = _managePinUseCase.getSavedPin();
    if (enteredPin.value == savedPin) {
      sessionService.isPinVerified.value = true; // تعيين حالة التحقق كصحيحة
      print("PIN Verified, navigating to /home...");
      Get.offAllNamed('/home');
    } else {
      Get.snackbar('notice'.tr, 'pin_error'.tr, snackPosition: SnackPosition.BOTTOM);
      enteredPin.value = '';
    }
  }
}
    }
  