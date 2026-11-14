import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../utils/form_validators.dart';

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController controller = Get.find<AuthController>();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    final TextEditingController otpController = TextEditingController();
    final TextEditingController newPasswordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('تعيين كلمة مرور جديدة - GetX'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  const Text(
                    'أدخل رمز التحقق وكلمة المرور الجديدة',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  // حقل رمز التحقق OTP (6 أرقام حصراً)
                  TextFormField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    validator: FormValidators.validateOtp,
                    decoration: const InputDecoration(
                      labelText: 'رمز التحقق (OTP - 6 أرقام)',
                      prefixIcon: Icon(Icons.security),
                      border: OutlineInputBorder(),
                      counterText: '',
                    ),
                  ),
                  const SizedBox(height: 16),

                  // حقل كلمة المرور الجديدة
                  Obx(() => TextFormField(
                        controller: newPasswordController,
                        obscureText: controller.obscurePassword.value,
                        validator: FormValidators.validateStrongPassword,
                        decoration: InputDecoration(
                          labelText: 'كلمة المرور الجديدة (قوية)',
                          prefixIcon: const Icon(Icons.lock),
                          suffixIcon: IconButton(
                            icon: Icon(
                              controller.obscurePassword.value
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: controller.togglePassword,
                          ),
                          border: const OutlineInputBorder(),
                        ),
                      )),
                  const SizedBox(height: 16),

                  // حقل تأكيد كلمة المرور الجديدة
                  Obx(() => TextFormField(
                        controller: confirmPasswordController,
                        obscureText: controller.obscureConfirmPassword.value,
                        validator: (value) => FormValidators.validateConfirmPassword(
                          value,
                          newPasswordController.text,
                        ),
                        decoration: InputDecoration(
                          labelText: 'تأكيد كلمة المرور الجديدة',
                          prefixIcon: Icon(Icons.lock_reset),
                          suffixIcon: IconButton(
                            icon: Icon(
                              controller.obscureConfirmPassword.value
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: controller.toggleConfirmPassword,
                          ),
                          border: const OutlineInputBorder(),
                        ),
                      )),
                  const SizedBox(height: 25),

                  // زر تحديث كلمة المرور
                  Obx(() => controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                controller.resetPassword(
                                  otpController.text.trim(),
                                  newPasswordController.text.trim(),
                                );
                              }
                            },
                            child: const Text(
                              'تحديث كلمة المرور',
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                        )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}