import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../notifiers/auth_notifier.dart';
import '../../utils/form_validators.dart';
import 'reset_password_page.dart';

class ForgotPasswordPage extends ConsumerWidget {
  ForgotPasswordPage({super.key});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController identifierController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final authNotifier = ref.read(authProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('استعادة كلمة المرور - Riverpod'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  const Text('أدخل بريدك الإلكتروني أو رقمك الأكاديمي', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: identifierController,
                    validator: FormValidators.validateIdentifier,
                    decoration: const InputDecoration(labelText: 'البريد أو الرقم الأكاديمي', prefixIcon: Icon(Icons.person), border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 20),
                  authState.isLoading
                      ? const CircularProgressIndicator()
                      : SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                authNotifier.sendPasswordResetCode(
                                  identifierController.text.trim(),
                                  const ResetPasswordPage(),
                                  context,
                                );
                              }
                            },
                            child: const Text('إرسال رمز التحقق', style: TextStyle(fontSize: 18)),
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