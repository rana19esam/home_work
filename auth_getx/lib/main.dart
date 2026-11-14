import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/auth/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // استخدمنا GetMaterialApp بدلاً من MaterialApp لتفعيل مميزات GetX (مثل التنقل والتنبيهات)
    return GetMaterialApp(
      title: 'Student Auth Assignment',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: LoginPage(), // جعلنا شاشة تسجيل الدخول هي الشاشة الأولى عند تشغيل التطبيق
    );
  }
}