import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../notifiers/auth_notifier.dart';
import '../../utils/form_validators.dart';

class ResetPasswordPage extends ConsumerWidget {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final authNotifier = ref.read(authProvider.notifier);
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    final TextEditingController otpController = TextEditingController();
    final TextEditingController newPasswordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('تعيين كلمة مرور جديدة - Riverpod'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    validator: FormValidators.validateOtp,
                    decoration: const InputDecoration(labelText: 'رمز التحقق (OTP)', prefixIcon: Icon(Icons.security), border: OutlineInputBorder(), counterText: ''),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: newPasswordController,
                    obscureText: authState.obscurePassword,
                    validator: FormValidators.validateStrongPassword,
                    decoration: InputDecoration(
                      labelText: 'كلمة المرور الجديدة',
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(authState.obscurePassword ? Icons.visibility_off : Icons.visibility),
                        onPressed: authNotifier.togglePassword,
                      ),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: confirmPasswordController,
                    obscureText: authState.obscureConfirmPassword,
                    validator: (value) => FormValidators.validateConfirmPassword(value, newPasswordController.text),
                    decoration: InputDecoration(
                      labelText: 'تأكيد كلمة المرور الجديدة',
                      prefixIcon: const Icon(Icons.lock_reset),
                      suffixIcon: IconButton(
                        icon: Icon(authState.obscureConfirmPassword ? Icons.visibility_off : Icons.visibility),
                        onPressed: authNotifier.toggleConfirmPassword,
                      ),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 25),
                  authState.isLoading
                      ? const CircularProgressIndicator()
                      : SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                authNotifier.resetPassword(
                                  otpController.text.trim(),
                                  newPasswordController.text.trim(),
                                  context,
                                );
                              }
                            },
                            child: const Text('تحديث كلمة المرور', style: TextStyle(fontSize: 18)),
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