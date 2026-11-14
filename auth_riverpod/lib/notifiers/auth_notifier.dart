import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';
import '../repositories/auth_repository.dart';

// 1. كلاس الحالة (AuthState): يحفظ جميع المتغيرات التي تتغير في الشاشات
class AuthState {
  final bool isLoading;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final bool rememberMe;
  final bool agreeTerms;

  AuthState({
    this.isLoading = false,
    this.obscurePassword = true,
    this.obscureConfirmPassword = true,
    this.rememberMe = false,
    this.agreeTerms = false,
  });

  // دالة نسخ الحالة لتعديل جزء منها مع بقية المتغيرات كما هي
  AuthState copyWith({
    bool? isLoading,
    bool? obscurePassword,
    bool? obscureConfirmPassword,
    bool? rememberMe,
    bool? agreeTerms,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      obscureConfirmPassword: obscureConfirmPassword ?? this.obscureConfirmPassword,
      rememberMe: rememberMe ?? this.rememberMe,
      agreeTerms: agreeTerms ?? this.agreeTerms,
    );
  }
}

// 2. الـ Notifier الحديث (AuthNotifier): يحتوي على الدوال ومنطق العمل
class AuthNotifier extends Notifier<AuthState> {
  late final AuthRepository _repository;

  @override
  AuthState build() {
    _repository = AuthRepositoryImpl();
    return AuthState();
  }

  // تبديل إظهار/إخفاء كلمة المرور الأولى
  void togglePassword() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  // تبديل إظهار/إخفاء كلمة المرور لتأكيد
  void toggleConfirmPassword() {
    state = state.copyWith(obscureConfirmPassword: !state.obscureConfirmPassword);
  }

  // تبديل مربع "تذكرني"
  void toggleRememberMe(bool? val) {
    state = state.copyWith(rememberMe: val ?? false);
  }

  // تبديل مربع الموافقة على الشروط
  void toggleAgreeTerms(bool? val) {
    state = state.copyWith(agreeTerms: val ?? false);
  }

  // دالة تسجيل الدخول
  Future<bool> login(String identifier, String password, BuildContext context) async {
    try {
      state = state.copyWith(isLoading: true);
      
      final request = LoginRequest(identifier: identifier, password: password);
      UserModel user = await _repository.login(request);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تم تسجيل الدخول بنجاح، مرحباً ${user.fullName}'),
          backgroundColor: Colors.green,
        ),
      );
      return true;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceAll('Exception: ', '')),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // دالة إنشاء الحساب
  Future<bool> register(RegisterRequest request, BuildContext context) async {
    try {
      state = state.copyWith(isLoading: true);
      bool success = await _repository.register(request);
      
      if (success) {
        Navigator.pop(context); // الرجوع لشاشة الدخول
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم إنشاء حسابك الجامعي بنجاح'),
            backgroundColor: Colors.green,
          ),
        );
      }
      return success;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // دالة إرسال رمز التحقق
  Future<void> sendPasswordResetCode(String identifier, Widget nextScreen, BuildContext context) async {
    try {
      state = state.copyWith(isLoading: true);
      bool success = await _repository.sendPasswordResetCode(identifier);
      
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم إرسال رمز التحقق (OTP) إلى بريدك'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.push(context, MaterialPageRoute(builder: (_) => nextScreen));
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // دالة تعيين كلمة المرور الجديدة
  Future<void> resetPassword(String otp, String newPassword, BuildContext context) async {
    try {
      state = state.copyWith(isLoading: true);
      bool success = await _repository.resetPassword(otp: otp, newPassword: newPassword);
      
      if (success) {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('نجاح العملية'),
            content: const Text('تم تحديث كلمة المرور بنجاح!'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(ctx); // إغلاق الحوار
                  Navigator.pop(context); // الرجوع لشاشة الاستعادة
                  Navigator.pop(context); // الرجوع لشاشة الدخول
                },
                child: const Text('الذهاب لتسجيل الدخول'),
              ),
            ],
          ),
        );
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }
}

// 3. المزود (Provider) الذي سنستدعيه داخل الشاشات
final authProvider = NotifierProvider<AuthNotifier, AuthState>(() {
  return AuthNotifier();
});