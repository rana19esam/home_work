import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/session_service.dart';

class PinGuard extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final sessionService = Get.find<SessionService>();
    
    // إذا لم يتم التحقق من الرمز، يتم تحويله لشاشة الـ PIN
    if (!sessionService.isPinVerified.value) {
      return const RouteSettings(name: '/pin');
    }
    return null;
  }
}