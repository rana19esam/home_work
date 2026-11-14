import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/user_model.dart';
import '../repositories/auth_repository.dart';

class AuthController extends GetxController {
  final AuthRepository _repository = AuthRepositoryImpl();

  var isLoading = false.obs;
  var obscurePassword = true.obs;
  var obscureConfirmPassword = true.obs;
  var rememberMe = false.obs;
  var agreeTerms = false.obs;

  void togglePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPassword() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  void toggleRememberMe(bool? val) {
    rememberMe.value = val ?? false;
  }

  void toggleAgreeTerms(bool? val) {
    agreeTerms.value = val ?? false;
  }

  Future<void> login(String identifier, String password) async {
    try {
      isLoading.value = true;
      final request = LoginRequest(
        identifier: identifier,
        password: password,
      );
      UserModel user = await _repository.login(request);
      Get.snackbar(
        'أهلاً بك',
        'تم تسجيل الدخول بنجاح، مرحباً ${user.fullName}',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'خطأ',
        e.toString().replaceAll('Exception: ', ''),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register(RegisterRequest request) async {
    try {
      isLoading.value = true;
      bool success = await _repository.register(request);
      if (success) {
        Get.back();
        Get.snackbar(
          'تم بنجاح',
          'تم إنشاء حسابك الجامعي، يمكنك الدخول الآن',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar('خطأ', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendPasswordResetCode(String identifier, Widget nextScreen) async {
    try {
      isLoading.value = true;
      bool success = await _repository.sendPasswordResetCode(identifier);
      if (success) {
        Get.snackbar(
          'تم الإرسال',
          'تم إرسال رمز التحقق (OTP) إلى بريدك',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.to(() => nextScreen);
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resetPassword(String otp, String newPassword) async {
    try {
      isLoading.value = true;
      bool success = await _repository.resetPassword(
        otp: otp,
        newPassword: newPassword,
      );
      if (success) {
        Get.defaultDialog(
          title: 'نجاح العملية',
          middleText: 'تم تحديث كلمة المرور بنجاح!',
          textConfirm: 'الذهاب لتسجيل الدخول',
          confirmTextColor: Colors.white,
          onConfirm: () {
            Get.back();
            Get.back();
            Get.back();
          },
        );
      }
    } finally {
      isLoading.value = false;
    }
  }
}