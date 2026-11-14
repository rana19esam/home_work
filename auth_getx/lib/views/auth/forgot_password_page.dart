import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../utils/form_validators.dart';
import 'reset_password_page.dart';

class ForgotPasswordPage extends StatelessWidget {
  ForgotPasswordPage({super.key});

  final AuthController controller = Get.find<AuthController>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController identifierController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('استعادة كلمة المرور - GetX'),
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
                  // البطاقة التوجيهية أعلى الشاشة
                  Card(
                    color: Colors.blue.shade50,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.blue, size: 30),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'أدخل بريدك الإلكتروني أو الرقم الأكاديمي المسجل، وسنرسل لك رمز تحقق (OTP) مكوناً من 6 أرقام لإعادة تعيين كلمة المرور.',
                              style: TextStyle(fontSize: 14, color: Colors.black87),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // حقل البريد أو الرقم الأكاديمي
                  TextFormField(
                    controller: identifierController,
                    validator: FormValidators.validateIdentifier,
                    decoration: const InputDecoration(
                      labelText: 'البريد الإلكتروني أو الرقم الأكاديمي',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // زر إرسال رمز التحقق
                  Obx(() => controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                controller.sendPasswordResetCode(
                                  identifierController.text.trim(),
                                  const ResetPasswordPage(),
                                );
                              }
                            },
                            child: const Text(
                              'إرسال رمز التحقق',
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                        )),
                  const SizedBox(height: 15),

                  // زر العودة لتسجيل الدخول
                  TextButton(
                    onPressed: () => Get.back(),
                    child: const Text('العودة لتسجيل الدخول'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}