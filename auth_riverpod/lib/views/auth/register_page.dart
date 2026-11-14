import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../notifiers/auth_notifier.dart';
import '../../models/user_model.dart';
import '../../utils/form_validators.dart';

class RegisterPage extends ConsumerWidget {
  RegisterPage({super.key});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController academicIdController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final authNotifier = ref.read(authProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('إنشاء حساب جديد - Riverpod'),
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
                      labelText: 'الاسم الكامل',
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
                      labelText: 'الرقم الأكاديمي (9-10 أرقام)',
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
                  TextFormField(
                    controller: passwordController,
                    obscureText: authState.obscurePassword,
                    validator: FormValidators.validateStrongPassword,
                    decoration: InputDecoration(
                      labelText: 'كلمة المرور القوية',
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          authState.obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: authNotifier.togglePassword,
                      ),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // حقل تأكيد كلمة المرور
                  TextFormField(
                    controller: confirmPasswordController,
                    obscureText: authState.obscureConfirmPassword,
                    validator: (value) => FormValidators.validateConfirmPassword(
                      value,
                      passwordController.text,
                    ),
                    decoration: InputDecoration(
                      labelText: 'تأكيد كلمة المرور',
                      prefixIcon: const Icon(Icons.lock_reset),
                      suffixIcon: IconButton(
                        icon: Icon(
                          authState.obscureConfirmPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: authNotifier.toggleConfirmPassword,
                      ),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // صندوق الموافقة على الشروط
                  Row(
                    children: [
                      Checkbox(
                        value: authState.agreeTerms,
                        onChanged: authNotifier.toggleAgreeTerms,
                      ),
                      const Expanded(
                        child: Text(
                          'أوافق على اللوائح والشروط الأكاديمية للجامعة',
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // زر إنشاء الحساب
                  authState.isLoading
                      ? const CircularProgressIndicator()
                      : SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                if (!authState.agreeTerms) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('يجب الموافقة على الشروط الأكاديمية أولاً'),
                                      backgroundColor: Colors.orange,
                                    ),
                                  );
                                  return;
                                }
                                final request = RegisterRequest(
                                  fullName: fullNameController.text.trim(),
                                  academicId: academicIdController.text.trim(),
                                  email: emailController.text.trim(),
                                  password: passwordController.text.trim(),
                                  acceptedTerms: authState.agreeTerms,
                                );
                                authNotifier.register(request, context);
                              }
                            },
                            child: const Text(
                              'إنشاء الحساب',
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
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