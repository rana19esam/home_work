import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../models/user_model.dart';
import '../../utils/form_validators.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final AuthController controller = Get.find<AuthController>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController academicIdController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إنشاء حساب جديد - GetX'),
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
                    'تسجيل حساب طالب جديد',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  // حقل الاسم الكامل
                  TextFormField(
                    controller: fullNameController,
                    validator: FormValidators.validateFullName,
                    decoration: const InputDecoration(
                      labelText: 'الاسم الكامل (≥ 3 محارف)',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // حقل الرقم الأكاديمي
                  TextFormField(
                    controller: academicIdController,
                    keyboardType: TextInputType.number,
                    validator: FormValidators.validateAcademicId,
                    decoration: const InputDecoration(
                      labelText: 'الرقم الأكاديمي (9-10 أرقام حصراً)',
                      prefixIcon: Icon(Icons.badge),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // حقل البريد الجامعي
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: FormValidators.validateEmail,
                    decoration: const InputDecoration(
                      labelText: 'البريد الإلكتروني الجامعي',
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // حقل كلمة المرور القوية
                  Obx(() => TextFormField(
                        controller: passwordController,
                        obscureText: controller.obscurePassword.value,
                        validator: FormValidators.validateStrongPassword,
                        decoration: InputDecoration(
                          labelText: 'كلمة المرور (قوية: حروف وأرقام)',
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

                  // حقل تأكيد كلمة المرور
                  Obx(() => TextFormField(
                        controller: confirmPasswordController,
                        obscureText: controller.obscureConfirmPassword.value,
                        validator: (value) => FormValidators.validateConfirmPassword(
                          value,
                          passwordController.text,
                        ),
                        decoration: InputDecoration(
                          labelText: 'تأكيد كلمة المرور',
                          prefixIcon: const Icon(Icons.lock_reset),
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
                  const SizedBox(height: 10),

                  // صندوق الموافقة على اللوائح والشروط الأكاديمية (إلزامي)
                  Row(
                    children: [
                      Obx(() => Checkbox(
                            value: controller.agreeTerms.value,
                            onChanged: controller.toggleAgreeTerms,
                          )),
                      const Expanded(
                        child: Text(
                          'أوافق على اللوائح والشروط الأكاديمية للجامعة',
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // زر إنشاء الحساب مع مؤشر التحميل
                  Obx(() => controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                if (!controller.agreeTerms.value) {
                                  Get.snackbar(
                                    'تنبيه',
                                    'يجب الموافقة على الشروط الأكاديمية أولاً',
                                    backgroundColor: Colors.orange,
                                    colorText: Colors.white,
                                  );
                                  return;
                                }

                                final request = RegisterRequest(
                                  fullName: fullNameController.text.trim(),
                                  academicId: academicIdController.text.trim(),
                                  email: emailController.text.trim(),
                                  password: passwordController.text.trim(),
                                  acceptedTerms: controller.agreeTerms.value, // <-- أضفنا هذه هنا
                                );

                                controller.register(request);
                              }
                            },
                            child: const Text(
                              'إنشاء الحساب',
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