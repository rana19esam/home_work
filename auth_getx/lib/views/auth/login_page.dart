import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../utils/form_validators.dart';
import 'register_page.dart';
import 'forgot_password_page.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  // 1. استدعاء غرفة التحكم (Controller)
  final AuthController controller = Get.put(AuthController());

  // 2. مفتاح النموذج للفحص (Form Key)
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // 3. متحكمات حقول النص
  final TextEditingController identifierController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تسجيل الدخول - GetX'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'مرحباً بك مجدداً!',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  // حقل المعرف الأكاديمي أو البريد
                  TextFormField(
                    controller: identifierController,
                    validator: FormValidators.validateIdentifier,
                    decoration: const InputDecoration(
                      labelText: 'البريد أو الرقم الأكاديمي',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // حقل كلمة المرور مع خاصية الإخفاء/الإظهار (Obscure Toggle)
                  Obx(() => TextFormField(
                        controller: passwordController,
                        obscureText: controller.obscurePassword.value,
                        validator: FormValidators.validateLoginPassword,
                        decoration: InputDecoration(
                          labelText: 'كلمة المرور',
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
                  const SizedBox(height: 10),

                  // صف "تذكرني" و "نسيت كلمة المرور؟"
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Obx(() => Checkbox(
                                value: controller.rememberMe.value,
                                onChanged: controller.toggleRememberMe,
                              )),
                          const Text('تذكرني'),
                        ],
                      ),
                      TextButton(
                        onPressed: () => Get.to(() => ForgotPasswordPage()),
                        child: const Text('نسيت كلمة المرور؟'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // زر تسجيل الدخول مع مؤشر التحميل (Loading Indicator)
                  Obx(() => controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              // التحقق من صحة الحقول عبر GlobalKey<FormState>
                              if (formKey.currentState!.validate()) {
                                controller.login(
                                  identifierController.text.trim(),
                                  passwordController.text.trim(),
                                );
                              }
                            },
                            child: const Text(
                              'تسجيل الدخول',
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                        )),
                  const SizedBox(height: 15),

                  // رابط التوجه لشاشة إنشاء الحساب
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('ليس لديك حساب؟'),
                      TextButton(
                        onPressed: () => Get.to(() => RegisterPage()),
                        child: const Text('إنشاء حساب جديد'),
                      ),
                    ],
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